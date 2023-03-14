From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CrystFEL: support aarch64-linux and HDF5 on Darwin
Date: Tue, 14 Mar 2023 00:16:13 +0000
Message-ID: <218968.rc1134740949@nixpkgs.nixlore.dev>
In-Reply-To: <218968.patch.f43390024ce7@nixpkgs.nixlore.dev>
References: <218968@nixpkgs.nixlore.dev> <218968.patch.f43390024ce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218968#discussion_r1134740949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -145,10 +149,17 @@ let
>      src = fetchFromGitHub {
>        owner = "nexusformat";
>        repo = pname;
> -      rev = "d469f175e5273c1d488e71a6134f84088f57d39c";
> -      sha256 = "1jrzzh75i68ad1yrim7s1nx9wy0s49ghkziahs71mm5azprm6gh9";
> +      rev = "master";

This is not reproducible. You need to use the hash of the current head commit of the branch
