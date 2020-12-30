From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] akonadi: add missing kaccounts deps
Date: Wed, 30 Dec 2020 20:07:35 +0000
Message-ID: <107948.rc550313288@nixpkgs.nixlore.dev>
In-Reply-To: <107948.patch.eb6bdaa89b66@nixpkgs.nixlore.dev>
References: <107948@nixpkgs.nixlore.dev> <107948.patch.eb6bdaa89b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107948#discussion_r550313288
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28435,6 +28435,8 @@ in
>    serviio = callPackage ../servers/serviio {};
>    selinux-python = callPackage ../os-specific/linux/selinux-python { };
>  
> +  signond = libsForQt5.callPackage ../development/libraries/signond {};

This must be moved into `mkLibsForQt5`.
