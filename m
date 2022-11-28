From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc/rl-2211: cleanup
Date: Mon, 28 Nov 2022 13:32:57 +0000
Message-ID: <203391.rc1033547157@nixpkgs.nixlore.dev>
In-Reply-To: <203391.patch.07fe1b987bb6@nixpkgs.nixlore.dev>
References: <203391@nixpkgs.nixlore.dev> <203391.patch.07fe1b987bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203391#discussion_r1033547157
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -1,14 +1,55 @@
> [...]
> +
> +- PHP is now built `NTS` (Non-Thread Safe) style by default, for Apache and
> +  `mod_php` usage we still enable `ZTS` (Zend Thread Safe). This has been a
> +  common practice for a long time in other distributions.
> +
> +- PHP 8.2.0 RC 7 is available.
> +
> +- `protonup` has been aliased to and replaced by `protonup-ng` due to upstream not maintaining it.

Never heard of this package before. Is this a notable change?
