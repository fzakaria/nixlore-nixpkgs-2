From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotdoc: init at 0.12.2
Date: Sun, 27 Sep 2020 17:58:50 +0000
Message-ID: <98767.rc495598247@nixpkgs.nixlore.dev>
In-Reply-To: <98767.patch.7c10a10e159b@nixpkgs.nixlore.dev>
References: <98767@nixpkgs.nixlore.dev> <98767.patch.7c10a10e159b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98767#discussion_r495598247
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7470,6 +7474,8 @@ in {
>  
>    wheel = callPackage ../development/python-modules/wheel { };
>  
> +  wheezy.template = callPackage ../development/python-modules/wheezy.template { };

normalized name, so `wheezy-template`
