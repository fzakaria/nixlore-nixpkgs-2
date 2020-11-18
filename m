From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/defaults: init
Date: Wed, 18 Nov 2020 00:47:06 +0000
Message-ID: <101127.rc525621605@nixpkgs.nixlore.dev>
In-Reply-To: <101127.patch.f6e48f893d55@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev> <101127.patch.f6e48f893d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127#discussion_r525621605
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -27,9 +27,7 @@ let
>        pkgs.gnutar
>        pkgs.gzip
>        pkgs.xz
> -      pkgs.less
>        pkgs.libcap
> -      pkgs.nano

To anyone else reviewing: This is fine since `<nixpkgs/nixos/modules/config/defaults.nix>` sets those as defaults for the new configuration options.
