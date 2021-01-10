From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ds_store: init at 1.3.0
Date: Sun, 10 Jan 2021 10:09:59 +0000
Message-ID: <108894.rc554543937@nixpkgs.nixlore.dev>
In-Reply-To: <108894.rc554527587@nixpkgs.nixlore.dev>
References: <108894@nixpkgs.nixlore.dev> <108894.rc554527587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108894#discussion_r554543937
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1890,6 +1890,8 @@ in {
>  
>    dropbox = callPackage ../development/python-modules/dropbox { };
>  
> +  ds_store = callPackage ../development/python-modules/ds_store { };

Addressed in 7a3427d
