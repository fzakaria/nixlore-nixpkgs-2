From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chia: 1.7.0 -> 2.0.1
Date: Mon, 20 Nov 2023 14:58:25 +0000
Message-ID: <252913.rc1399326116@nixpkgs.nixlore.dev>
In-Reply-To: <252913.patch.ac36ab1f41b0@nixpkgs.nixlore.dev>
References: <252913@nixpkgs.nixlore.dev> <252913.patch.ac36ab1f41b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252913#discussion_r1399326116
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blspy/default.nix b/pkgs/development/python-modules/blspy/default.nix
> @@ -13,24 +13,24 @@
>  
>  buildPythonPackage rec {
>    pname = "blspy";
> -  version = "1.0.16";
> +  version = "2.0.2";

```suggestion
  version = "2.0.2";
  pyproject = true;

```
