From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.autobahn: 22.7.1 -> 23.6.2
Date: Wed, 05 Jul 2023 16:50:12 +0000
Message-ID: <241713.rc1253379128@nixpkgs.nixlore.dev>
In-Reply-To: <241713.rc1253371117@nixpkgs.nixlore.dev>
References: <241713@nixpkgs.nixlore.dev> <241713.rc1253371117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241713#discussion_r1253379128
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
> @@ -49,22 +49,14 @@
> [...]
> -  version = "22.7.1";
> +  version = "23.6.2";
>    format = "setuptools";
>  
> -  disabled = pythonOlder "3.7";
> -
> -  patches = [
> -    (fetchpatch {

done
