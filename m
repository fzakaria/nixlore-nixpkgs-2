From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.relay: init at 0.6.3
Date: Mon, 15 May 2023 13:40:34 +0000
Message-ID: <227753.rc1193856460@nixpkgs.nixlore.dev>
In-Reply-To: <227753.patch.c554c3519745@nixpkgs.nixlore.dev>
References: <227753@nixpkgs.nixlore.dev> <227753.patch.c554c3519745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227753#discussion_r1193856460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
> @@ -0,0 +1,113 @@
> +{ stdenv
> +, lib
> +, fetchurl
> +, php
> +, openssl
> +, openssl_1_1

This will be marked insecure by the end of Mai.
