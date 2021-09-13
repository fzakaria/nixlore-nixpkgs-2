From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.binwalk: 2.3.2 -> 27
Date: Mon, 13 Sep 2021 06:18:08 +0000
Message-ID: <137599.rc707033857@nixpkgs.nixlore.dev>
In-Reply-To: <137599.patch.2ec1c66ffba0@nixpkgs.nixlore.dev>
References: <137599@nixpkgs.nixlore.dev> <137599.patch.2ec1c66ffba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137599#discussion_r707033857
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/binwalk/default.nix b/pkgs/development/python-modules/binwalk/default.nix
> @@ -22,13 +22,13 @@
>  
>  buildPythonPackage rec {
>    pname = "binwalk";
> -  version = "2.3.2";
> +  version = "27";

Version seems incorrect: should probably be [`2.3.3`](https://github.com/ReFirmLabs/binwalk/releases/tag/v2.3.3) instead.
