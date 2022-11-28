From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc/rl-2211: cleanup
Date: Mon, 28 Nov 2022 13:39:59 +0000
Message-ID: <203391.rc1033554722@nixpkgs.nixlore.dev>
In-Reply-To: <203391.patch.07fe1b987bb6@nixpkgs.nixlore.dev>
References: <203391@nixpkgs.nixlore.dev> <203391.patch.07fe1b987bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203391#discussion_r1033554722
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -1,14 +1,55 @@
> [...]
> +
> +- PHP now defaults to PHP 8.1, updated from 8.0.
> +
> +- PHP is now built `NTS` (Non-Thread Safe) style by default, for Apache and
> +  `mod_php` usage we still enable `ZTS` (Zend Thread Safe). This has been a
> +  common practice for a long time in other distributions.
> +
> +- PHP 8.2.0 RC 7 is available.

I think we just need one paragraph for php. Also agree that we can drop the release candidate.
