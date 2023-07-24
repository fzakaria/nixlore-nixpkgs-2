From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Mon, 24 Jul 2023 01:44:41 +0000
Message-ID: <244907.rc1271642614@nixpkgs.nixlore.dev>
In-Reply-To: <244907@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271642614
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-loader-options.nix b/nixos/lib/make-loader-options.nix
> @@ -0,0 +1,38 @@
> +{ lib }:

rename file `make-bootloader-options`, and be mindful about loader vs. bootloader usage everywhere.
