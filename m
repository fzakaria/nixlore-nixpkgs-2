From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hpccm: init at 22.5.0
Date: Fri, 17 Jun 2022 22:13:47 +0000
Message-ID: <177669.rc900527364@nixpkgs.nixlore.dev>
In-Reply-To: <177669.rc900049028@nixpkgs.nixlore.dev>
References: <177669@nixpkgs.nixlore.dev> <177669.rc900049028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177669#discussion_r900527364
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4009,6 +4011,8 @@ in {
>  
>    hpack = callPackage ../development/python-modules/hpack { };
>  
> +  hpccm = callPackage ../development/python-modules/hpccm { };

Hello Sandro, this is both a python application and package.
