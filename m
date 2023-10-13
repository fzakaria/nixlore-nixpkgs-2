From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: init at v1.0.1
Date: Fri, 13 Oct 2023 14:49:34 +0000
Message-ID: <256516.rc1358368906@nixpkgs.nixlore.dev>
In-Reply-To: <256516.r1676667448@nixpkgs.nixlore.dev>
References: <256516@nixpkgs.nixlore.dev> <256516.r1676667448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256516#discussion_r1358368906
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5626,6 +5626,8 @@ with pkgs;
>  
>    gti = callPackage ../tools/misc/gti { };
>  
> +  harlequin = callPackage ../by-name/ha/harlequin { };
> +

rename `pkgs/by-name/ha/harlequin/default.nix` -> `pkgs/by-name/ha/harlequin/package.nix` and these two lines can be deleted.
