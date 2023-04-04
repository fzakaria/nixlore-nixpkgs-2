From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.distlib: remove unnecessary and unreproducible exe's
Date: Tue, 04 Apr 2023 16:43:48 +0000
Message-ID: <224670.rc1157513921@nixpkgs.nixlore.dev>
In-Reply-To: <224670.patch.68ee8c7d3930@nixpkgs.nixlore.dev>
References: <224670@nixpkgs.nixlore.dev> <224670.patch.68ee8c7d3930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224670#discussion_r1157513921
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distlib/default.nix b/pkgs/development/python-modules/distlib/default.nix
> @@ -1,4 +1,5 @@
> -{ lib

Nit: This diff could be cleaner if you just added stdenv as second arg.
