From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phinger-cursors: init at 1.1
Date: Mon, 31 Jan 2022 19:20:52 +0000
Message-ID: <156943.rc795989631@nixpkgs.nixlore.dev>
In-Reply-To: <156943.rc795979426@nixpkgs.nixlore.dev>
References: <156943@nixpkgs.nixlore.dev> <156943.rc795979426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156943#discussion_r795989631
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/phinger-cursors/default.nix b/pkgs/data/icons/phinger-cursors/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenvNoCC, fetchurl }:
> +
> +stdenvNoCC.mkDerivation rec {

Doesn't work, `sourceRoot` is needed since the archive contains multiple directories.
