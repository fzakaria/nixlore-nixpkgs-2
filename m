From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdisplay-info: init at 0.1.0
Date: Tue, 14 Feb 2023 15:15:02 +0000
Message-ID: <216315.rc1105961133@nixpkgs.nixlore.dev>
In-Reply-To: <216315.rc1105924798@nixpkgs.nixlore.dev>
References: <216315@nixpkgs.nixlore.dev> <216315.rc1105924798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216315#discussion_r1105961133
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdisplay-info/default.nix b/pkgs/development/libraries/libdisplay-info/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "sha256-jfi7RpEtyQicW0WWhrQg28Fta60YWxTbpbmPHmXxDhw=";
> +  };
> +
> +  nativeBuildInputs = [ meson pkg-config ninja edid-decode python3 ];
> +
> +  buildInputs = [ hwdata ];
> +
> +  prePatch = ''

If some coding-style rule is not in [the manual](https://nixos.org/manual/nixpkgs/unstable/#id-1.6) nor in the [CONTRIBUTING docs](https://github.com/NixOS/nixpkgs/blob/3d53723112c6045bd6534ebeb536056fec5a16f8/CONTRIBUTING.md#submitting-changes), then I don't see reasons to comply.

- I've CENSORED some traumas in an edit -

Considering, we have great tools like `nixpkgs-fmt` (that I used in this file). We should just enforce its usage through CI and put all the tasteful rules in there.

Everything that is not documented, open space for conflicting argues and takes contributors and maintainers time in a boomerang during code-review that should focus on code instead of style.
