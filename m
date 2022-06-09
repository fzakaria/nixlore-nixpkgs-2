From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eww: 0.2.0 -> 0.3.0
Date: Thu, 09 Jun 2022 18:28:14 +0000
Message-ID: <176776.rc893834234@nixpkgs.nixlore.dev>
In-Reply-To: <176776.rc891754919@nixpkgs.nixlore.dev>
References: <176776@nixpkgs.nixlore.dev> <176776.rc891754919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176776#discussion_r893834234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/eww/default.nix b/pkgs/applications/window-managers/eww/default.nix
> @@ -10,16 +10,18 @@
> [...]
> -    sha256 = "050zc3w1z9f2vg6sz86mdxf345gd3s3jf09gf4y8y1mqkzs86b8x";
> +    sha256 = "055il2b3k8x6mrrjin6vkajpksc40phcp4j1iq0pi8v3j7zsfk1a";
>    };
>  
> -  cargoSha256 = "sha256-LejnTVv9rhL9CVW1fgj2gFv4amHQeziu5uaH2ae8AAw=";
> +  cargoSha256 = "sha256-3hGA730g8E4rwQ9V0wSLUcAEmockXi+spwp50cgf0Mw=";
> +
> +  cargoPatches = [ ./Cargo.lock.patch ];

> In my opinion it is either a patchfile to be used here, or some mechanism that understands the TOML and can emit an updated TOML, similar to how one would/could use `jq` do patch a JSON file.

Thats over engineered. We don't do that.
