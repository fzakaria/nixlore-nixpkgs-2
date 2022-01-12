From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Displaylink 55beta evdi v1100
Date: Wed, 12 Jan 2022 11:52:55 +0000
Message-ID: <154647.rc783005027@nixpkgs.nixlore.dev>
In-Reply-To: <154647.rc782576988@nixpkgs.nixlore.dev>
References: <154647@nixpkgs.nixlore.dev> <154647.rc782576988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154647#discussion_r783005027
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/evdi_fix_flags.diff b/pkgs/os-specific/linux/evdi/evdi_fix_flags.diff
> @@ -0,0 +1,13 @@
> [...]
> +--- a/Makefile
> ++++ b/Makefile
> +@@ -2,7 +2,7 @@
> + # Copyright (c) 2015 - 2020 DisplayLink (UK) Ltd.
> + #
> + 
> +-FLAGS=-Werror -Wextra -Wall -Wmissing-prototypes -Wstrict-prototypes -Wno-error=missing-field-initializers -Werror=sign-compare
> ++FLAGS=-Wextra -Wall -Wmissing-prototypes -Wstrict-prototypes -Wno-error=missing-field-initializers

You are right, I thought it was left out intended as I'm not really familiar with C :D
Fixed and working 👍🏻  thanks, much more elegant solution!
