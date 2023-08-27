From: "iitsdani" <iitsdani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feat: add aspect-cli 5.5.4 derivation
Date: Sun, 27 Aug 2023 12:57:59 +0000
Message-ID: <251557.rc1306661420@nixpkgs.nixlore.dev>
In-Reply-To: <251557.rc1306598703@nixpkgs.nixlore.dev>
References: <251557@nixpkgs.nixlore.dev> <251557.rc1306598703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251557#discussion_r1306661420
X-GitHub-Login: iitsdani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aspect-cli/default.nix b/pkgs/development/tools/aspect-cli/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "5.5.4";
> +
> +  src = fetchurl {
> +    inherit sha256;
> +    url = "https://github.com/aspect-build/aspect-cli/releases/download/${version}/aspect-${platform}";
> +  };
> +
> +  phases = [ "installPhase" ];

I see, I have seen this pattern around and thought it was ok to use (e.g. the very [mkShell derivation](https://github.com/NixOS/nixpkgs/blob/da3790467235e8b37dea585bb94da4885d495806/pkgs/build-support/mkshell/default.nix#L44)).

What would you have me do instead?
