From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python oscpy
Date: Thu, 23 Jun 2022 04:40:21 +0000
Message-ID: <178312.rc904511706@nixpkgs.nixlore.dev>
In-Reply-To: <178312.rc902083577@nixpkgs.nixlore.dev>
References: <178312@nixpkgs.nixlore.dev> <178312.rc902083577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178312#discussion_r904511706
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4260,6 +4260,8 @@ in {
>  
>    oscrypto = callPackage ../development/python-modules/oscrypto { };
>  
> +  oscpy = callPackage ../development/python-modules/oscpy { };

It includes a command line utility, but its main use is as a library.
