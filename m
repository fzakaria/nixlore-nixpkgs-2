From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Mon, 07 Aug 2023 00:56:08 +0000
Message-ID: <245670.rc1285291750@nixpkgs.nixlore.dev>
In-Reply-To: <245670.rc1283935023@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.rc1283935023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1285291750
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6910,6 +6910,8 @@ self: super: with self; {
>  
>    nbmerge = callPackage ../development/python-modules/nbmerge { };
>  
> +  nbqa = callPackage ../development/python-modules/nbqa { };

All done.
