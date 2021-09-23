From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: propagate important meta attrs to FHSEnv wrapper
Date: Thu, 23 Sep 2021 19:12:54 +0000
Message-ID: <139004.rc715080922@nixpkgs.nixlore.dev>
In-Reply-To: <139004.patch.1fc860b9ede1@nixpkgs.nixlore.dev>
References: <139004@nixpkgs.nixlore.dev> <139004.patch.1fc860b9ede1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139004#discussion_r715080922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/fhsenv.nix b/pkgs/applications/misc/lutris/fhsenv.nix
> @@ -121,4 +121,16 @@ in buildFHSUserEnv {
> [...]
> +      homepage
> +      description
> +      platforms
> +      license
> +      maintainers
> +      broken;
> +
> +    mainProgram = "lutris";

Why not inherit everything and overwrite mainProgram?
