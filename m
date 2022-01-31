From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phinger-cursors: init at 1.1
Date: Mon, 31 Jan 2022 19:06:11 +0000
Message-ID: <156943.rc795979426@nixpkgs.nixlore.dev>
In-Reply-To: <156943.patch.91d26f50dcb3@nixpkgs.nixlore.dev>
References: <156943@nixpkgs.nixlore.dev> <156943.patch.91d26f50dcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156943#discussion_r795979426
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/phinger-cursors/default.nix b/pkgs/data/icons/phinger-cursors/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenvNoCC, fetchurl }:
> +
> +stdenvNoCC.mkDerivation rec {

Maybe use fetchurl with postFetch instead
