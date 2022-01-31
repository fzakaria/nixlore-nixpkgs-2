From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: add optional seafdav service
Date: Mon, 31 Jan 2022 03:41:54 +0000
Message-ID: <152069.rc795323018@nixpkgs.nixlore.dev>
In-Reply-To: <152069.patch.70359744ca07@nixpkgs.nixlore.dev>
References: <152069@nixpkgs.nixlore.dev> <152069.patch.70359744ca07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152069#discussion_r795323018
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8867,6 +8867,8 @@ in {
>      python3 = self.python;
>    });
>  
> +  seafobj = callPackage ../development/python-modules/seafobj { };

This file should be alphabetically ordered.
