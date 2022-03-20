From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-team: init at 1.7.0
Date: Sun, 20 Mar 2022 15:02:44 +0000
Message-ID: <164372.rc830629717@nixpkgs.nixlore.dev>
In-Reply-To: <164372.rc830528338@nixpkgs.nixlore.dev>
References: <164372@nixpkgs.nixlore.dev> <164372.rc830528338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164372#discussion_r830629717
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26141,6 +26141,8 @@ with pkgs;
>  
>    git-review = python3Packages.callPackage ../applications/version-management/git-review { };
>  
> +  git-team = callPackage ../applications/version-management/git-and-tools/git-team {};

I'd agree if we didn't have at least 878 [open PRs for new packages](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22). Merge conflicts would not be fun.
