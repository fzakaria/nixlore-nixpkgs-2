From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lobster-two: remove
Date: Thu, 22 Jul 2021 17:39:40 +0000
Message-ID: <131070.rc675023000@nixpkgs.nixlore.dev>
In-Reply-To: <131070.patch.3e15231c5a29@nixpkgs.nixlore.dev>
References: <131070@nixpkgs.nixlore.dev> <131070.patch.3e15231c5a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131070#discussion_r675023000
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22445,7 +22445,7 @@ in
>  
>    lmodern = callPackage ../data/fonts/lmodern { };
>  
> -  lobster-two = callPackage ../data/fonts/lobster-two {};
> +  lobster-two = throw "lobster-two has been removed from nixpkgs, because it is included in google-fonts."; # added 2021-07-22

this should go in `aliases.nix`
