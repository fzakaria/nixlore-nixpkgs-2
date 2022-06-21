From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python oscpy
Date: Tue, 21 Jun 2022 01:22:29 +0000
Message-ID: <178312.rc902083577@nixpkgs.nixlore.dev>
In-Reply-To: <178312.patch.477578e8e318@nixpkgs.nixlore.dev>
References: <178312@nixpkgs.nixlore.dev> <178312.patch.477578e8e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178312#discussion_r902083577
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4260,6 +4260,8 @@ in {
>  
>    oscrypto = callPackage ../development/python-modules/oscrypto { };
>  
> +  oscpy = callPackage ../development/python-modules/oscpy { };

Is this a library, a program or both?
