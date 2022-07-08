From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Submit/newm
Date: Fri, 08 Jul 2022 00:44:44 +0000
Message-ID: <153264.rc916374386@nixpkgs.nixlore.dev>
In-Reply-To: <153264.patch.df596ab630c6@nixpkgs.nixlore.dev>
References: <153264@nixpkgs.nixlore.dev> <153264.patch.df596ab630c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153264#discussion_r916374386
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywm/default.nix b/pkgs/development/python-modules/pywm/default.nix
> @@ -0,0 +1,96 @@
> +{ lib,
> +pkgs,

Don't bring the world inside the expression. Pick the packages you need explicitly.
