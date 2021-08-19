From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyglet: 1.4.2 -> 1.5.19
Date: Thu, 19 Aug 2021 16:45:41 +0000
Message-ID: <134735.rc692312117@nixpkgs.nixlore.dev>
In-Reply-To: <134735.patch.5acd0cc938b4@nixpkgs.nixlore.dev>
References: <134735@nixpkgs.nixlore.dev> <134735.patch.5acd0cc938b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134735#discussion_r692312117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
> @@ -1,26 +1,31 @@
> [...]
> +, libpulseaudio
>  }:
>  
>  buildPythonPackage rec {
> -  version = "1.4.2";
> +  version = "1.5.19";
>    pname = "pyglet";
> +  disabled = !isPy3k;

Please use pythonOlder.
