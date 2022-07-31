From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biliass: 1.3.5 -> 1.3.4
Date: Sun, 31 Jul 2022 15:00:45 +0000
Message-ID: <184012.rc933999486@nixpkgs.nixlore.dev>
In-Reply-To: <184012.patch.ed4caff57e1f@nixpkgs.nixlore.dev>
References: <184012@nixpkgs.nixlore.dev> <184012.patch.ed4caff57e1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184012#discussion_r933999486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biliass/default.nix b/pkgs/development/python-modules/biliass/default.nix
> @@ -2,20 +2,20 @@
>  , buildPythonPackage
>  , fetchPypi
>  , pythonOlder
> -, protobuf
> +, protobuf4_21

This is not allowed in pythonPackages because it will cause issues if another protobuf is in the same python env.
