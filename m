From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add --rev to update-source-version, add a generic unstable updater
Date: Fri, 20 Nov 2020 18:56:43 +0000
Message-ID: <101083.rc527909368@nixpkgs.nixlore.dev>
In-Reply-To: <101083.patch.97e5fc3dc61a@nixpkgs.nixlore.dev>
References: <101083@nixpkgs.nixlore.dev> <101083.patch.97e5fc3dc61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101083#discussion_r527909368
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/qbe/default.nix b/pkgs/development/compilers/qbe/default.nix
> @@ -1,6 +1,9 @@
> -{ stdenv, fetchgit }:
> +{ stdenv
> +, fetchgit
> +, unstableUpdater

This should be fixed.
