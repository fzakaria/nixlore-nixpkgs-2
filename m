From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: init at 3.71.16
Date: Mon, 24 Jul 2023 19:27:41 +0000
Message-ID: <241992.rc1272664598@nixpkgs.nixlore.dev>
In-Reply-To: <241992.rc1272663971@nixpkgs.nixlore.dev>
References: <241992@nixpkgs.nixlore.dev> <241992.rc1272663971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241992#discussion_r1272664598
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/beeper/default.nix b/pkgs/applications/networking/instant-messengers/beeper/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, mkDerivation, fetchurl, appimageTools, imagemagick, libsecret, ... }:

Can you do a cleanup in these inputs? `mkDerivation` is not used I think.
