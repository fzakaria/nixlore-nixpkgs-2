From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlint: init at 0.15.1
Date: Mon, 21 Jun 2021 09:55:21 +0000
Message-ID: <127625.rc655238254@nixpkgs.nixlore.dev>
In-Reply-To: <127625.rc655102556@nixpkgs.nixlore.dev>
References: <127625@nixpkgs.nixlore.dev> <127625.rc655102556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127625#discussion_r655238254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1535,6 +1535,8 @@ in
>  
>    gitless = callPackage ../applications/version-management/gitless { python = python3; };
>  
> +  gitlint = python3Packages.callPackage ../tools/misc/gitlint { };

It should be either https://www.github.com/NixOS/nixpkgs/blob/4b4abd7b30c14912486e102a9c2c05d86991e4ee/pkgs/top-level/all-packages.nix#L762 or use buildPythonApplication.
