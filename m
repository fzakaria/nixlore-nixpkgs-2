From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Sat, 15 Apr 2023 19:09:33 +0000
Message-ID: <225401.rc1167626528@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1167626444@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1167626444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1167626528
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17965,7 +17967,12 @@ with pkgs;
>  
>    drm_info = callPackage ../development/tools/drm_info { };
>  
> -  drush = callPackage ../development/tools/misc/drush { };
> +  drush = throw (

But these are two different tools, do you really think we should move it to `aliases.nix` ?
