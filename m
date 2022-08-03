From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blindelephant: init at 7
Date: Wed, 03 Aug 2022 21:08:05 +0000
Message-ID: <184807.rc937139781@nixpkgs.nixlore.dev>
In-Reply-To: <184807.patch.a9f1e5e6c29a@nixpkgs.nixlore.dev>
References: <184807@nixpkgs.nixlore.dev> <184807.patch.a9f1e5e6c29a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184807#discussion_r937139781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/blindelephant/default.nix b/pkgs/tools/security/blindelephant/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, python2, fetchsvn }:
> +
> +python2.pkgs.buildPythonApplication rec {

python 2 is EOL and we are not accepting new packages for it.
