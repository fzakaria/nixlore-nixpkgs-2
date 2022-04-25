From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nuclear: Remove Package
Date: Mon, 25 Apr 2022 17:59:01 +0000
Message-ID: <170283.rc857889171@nixpkgs.nixlore.dev>
In-Reply-To: <170283.patch.a11c5ac12648@nixpkgs.nixlore.dev>
References: <170283@nixpkgs.nixlore.dev> <170283.patch.a11c5ac12648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170283#discussion_r857889171
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24465,8 +24465,6 @@ with pkgs;
>      noto-fonts-emoji-blob-bin
>      noto-fonts-extra;
>  
> -  nuclear = callPackage ../applications/audio/nuclear { };

Technical hint - while I do not endorse this PR for reasons mentioned by others, it should still be correct if it should have any chance of being merged.
Please add a `throw` to aliases.nix that mentions the removal of the package.
