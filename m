From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: Fix or comment where fetchFromGitHub fetches a commit which is not on a branch on the specified repo
Date: Tue, 26 Jan 2021 15:33:18 +0000
Message-ID: <110857.rc564604791@nixpkgs.nixlore.dev>
In-Reply-To: <110857.rc564595928@nixpkgs.nixlore.dev>
References: <110857@nixpkgs.nixlore.dev> <110857.rc564595928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110857#discussion_r564604791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/myrica/default.nix b/pkgs/data/fonts/myrica/default.nix
> @@ -5,8 +5,9 @@ fetchFromGitHub {
>  
>    owner = "tomokuni";
>    repo = "Myrica";
> -  rev = "b737107723bfddd917210f979ccc32ab3eb6dc20";
> -  sha256 = "187rklcibbkai6m08173ca99qn8v7xpdfdv0izpymmavj85axm12";
> +  # commit does not exist on any branch on the target repository

Almost all commits are no different and no longer contain the TCC files.
