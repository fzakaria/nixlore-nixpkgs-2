From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runc: 1.0.0-rc90 -> 1.0.0-rc91
Date: Thu, 02 Jul 2020 07:46:00 +0000
Message-ID: <91979.rc448811176@nixpkgs.nixlore.dev>
In-Reply-To: <91979.patch.ee7835ed54c3@nixpkgs.nixlore.dev>
References: <91979@nixpkgs.nixlore.dev> <91979.patch.ee7835ed54c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91979#discussion_r448811176
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/runc/default.nix b/pkgs/applications/virtualization/runc/default.nix
> @@ -12,33 +12,29 @@
>  , nixosTests
>  }:
>  
> -buildGoPackage rec {
> +buildGoModule rec {

Why are we switching from `buildGoPackage` to `buildGoModule`?
There is some push in nixpkgs to get rid of or reduce the usage of the latter.
