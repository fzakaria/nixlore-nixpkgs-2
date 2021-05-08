From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.b2sdk: 1.6.0 -> 1.7.0
Date: Sat, 08 May 2021 03:22:44 +0000
Message-ID: <122138.rc628691174@nixpkgs.nixlore.dev>
In-Reply-To: <122138.rc628660553@nixpkgs.nixlore.dev>
References: <122138@nixpkgs.nixlore.dev> <122138.rc628660553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122138#discussion_r628691174
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -491,6 +491,8 @@ in {
>  
>    arrow = callPackage ../development/python-modules/arrow { };
>  
> +  arrow_0 = callPackage ../development/python-modules/arrow/2.nix { };

I'll rename it then, backblaze is using it from python 3.
