From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashpay: remove
Date: Thu, 12 May 2022 15:44:43 +0000
Message-ID: <172699.rc871544292@nixpkgs.nixlore.dev>
In-Reply-To: <172699.patch.72e2e5843228@nixpkgs.nixlore.dev>
References: <172699@nixpkgs.nixlore.dev> <172699.patch.72e2e5843228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172699#discussion_r871544292
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31082,8 +31082,6 @@ with pkgs;
>  
>    cryptop = python3.pkgs.callPackage ../applications/blockchains/cryptop { };
>  
> -  dashpay = callPackage ../applications/blockchains/dashpay { };

Please also remove this directory and its contents.
