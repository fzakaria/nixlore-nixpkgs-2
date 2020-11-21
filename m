From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add --rev to update-source-version, add a generic unstable updater
Date: Sat, 21 Nov 2020 13:47:35 +0000
Message-ID: <101083.rc528198377@nixpkgs.nixlore.dev>
In-Reply-To: <101083.rc527909368@nixpkgs.nixlore.dev>
References: <101083@nixpkgs.nixlore.dev> <101083.rc527909368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101083#discussion_r528198377
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/qbe/default.nix b/pkgs/development/compilers/qbe/default.nix
> @@ -1,6 +1,9 @@
> -{ stdenv, fetchgit }:
> +{ stdenv
> +, fetchgit
> +, unstableUpdater

Oops, fixed
