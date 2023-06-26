From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php83: init at 8.3.0alpha2
Date: Mon, 26 Jun 2023 09:23:11 +0000
Message-ID: <239151.rc1241886432@nixpkgs.nixlore.dev>
In-Reply-To: <239151.rc1241873801@nixpkgs.nixlore.dev>
References: <239151@nixpkgs.nixlore.dev> <239151.rc1241873801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239151#discussion_r1241886432
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/fix-fileinfo-ext-php83.patch b/pkgs/development/interpreters/php/fix-fileinfo-ext-php83.patch
> @@ -0,0 +1,14 @@
> [...]
> + */
> +
> ++#ifdef HAVE_CONFIG_H
> ++#include "config.h"
> ++#endif
> + #include "php.h"
> +
> + #include "libmagic/magic.h"

Done
