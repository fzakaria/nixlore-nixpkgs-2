From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Sat, 23 Sep 2023 10:16:33 +0000
Message-ID: <253711.rc1334959736@nixpkgs.nixlore.dev>
In-Reply-To: <253711.rc1333655958@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.rc1333655958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1334959736
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9354,6 +9354,8 @@ with pkgs;
>  
>    incron = callPackage ../tools/system/incron { };
>  
> +  indexed_bzip2 = with python3Packages; toPythonApplication indexed_bzip2;

Fixed. Thank you for spotting this.
