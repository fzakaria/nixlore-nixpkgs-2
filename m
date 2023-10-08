From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcd: init at 0.15.2
Date: Sun, 08 Oct 2023 01:24:31 +0000
Message-ID: <259612.rc1349605926@nixpkgs.nixlore.dev>
In-Reply-To: <259612.rc1349572872@nixpkgs.nixlore.dev>
References: <259612@nixpkgs.nixlore.dev> <259612.rc1349572872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259612#discussion_r1349605926
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/dcd/default.nix b/pkgs/development/tools/language-servers/dcd/default.nix
> @@ -0,0 +1,74 @@
> +{ lib, stdenv, ldc, fetchFromGitHub }:
> +
> +let
> +  dcdVersion = "0.15.2";
> +  fetchSource = attrs: fetchFromGitHub (attrs // { name = attrs.repo; });

Removed it
