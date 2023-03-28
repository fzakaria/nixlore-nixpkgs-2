From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpbench: init at 1.2.10
Date: Tue, 28 Mar 2023 09:17:49 +0000
Message-ID: <223365.rc1150284911@nixpkgs.nixlore.dev>
In-Reply-To: <223365.rc1150282576@nixpkgs.nixlore.dev>
References: <223365@nixpkgs.nixlore.dev> <223365.rc1150282576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223365#discussion_r1150284911
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/phpbench/default.nix b/pkgs/development/tools/misc/phpbench/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchurl, makeBinaryWrapper, lib, php80 }:

`php81`  is throwing deprecations.
