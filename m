From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.web3: update to 6.3.0
Date: Fri, 05 May 2023 14:37:05 +0000
Message-ID: <230065.rc1186175552@nixpkgs.nixlore.dev>
In-Reply-To: <230065.rc1186165510@nixpkgs.nixlore.dev>
References: <230065@nixpkgs.nixlore.dev> <230065.rc1186165510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230065#discussion_r1186175552
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
> @@ -72,6 +72,10 @@ buildPythonPackage rec {
>  
>    doCheck = false;
>  
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "types-protobuf==3.19.13" "types-protobuf"

You're right, it's fine like this, let's move on :)
