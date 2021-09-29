From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mold: 0.9.3 -> 0.9.6
Date: Wed, 29 Sep 2021 20:39:17 +0000
Message-ID: <139920.rc718867451@nixpkgs.nixlore.dev>
In-Reply-To: <139920.patch.b6ff8217d889@nixpkgs.nixlore.dev>
References: <139920@nixpkgs.nixlore.dev> <139920.patch.b6ff8217d889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139920#discussion_r718867451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -12,23 +12,15 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256:1z9i8nvdl9h0zydh1gd9244q96n9x1gh5y90m71bghnh7nws0zmd";
> +    sha256 = "sha256:0mj258fy8l4i23jd6ail0xrrq3das7lmrf1brrr1591ahx4vjj14";
>    };
>  
> -  patches = [
> -    # Intercept all invocations of ld, ld.gold or ld.lld
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
