From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: use python 3.7
Date: Thu, 23 Jul 2020 20:17:11 +0000
Message-ID: <93677.rc459703186@nixpkgs.nixlore.dev>
In-Reply-To: <93677.patch.9d828dbbc600@nixpkgs.nixlore.dev>
References: <93677@nixpkgs.nixlore.dev> <93677.patch.9d828dbbc600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93677#discussion_r459703186
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22620,7 +22620,7 @@ in
>  
>    symlinks = callPackage ../tools/system/symlinks { };
>  
> -  syncplay = python3.pkgs.callPackage ../applications/networking/syncplay { };
> +  syncplay = python37.pkgs.callPackage ../applications/networking/syncplay { };

Maybe add a comment as to when this can be reverted.
