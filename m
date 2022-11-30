From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc/rl-2211: cleanup
Date: Wed, 30 Nov 2022 02:17:15 +0000
Message-ID: <203391.rc1035462978@nixpkgs.nixlore.dev>
In-Reply-To: <203391.rc1033526379@nixpkgs.nixlore.dev>
References: <203391@nixpkgs.nixlore.dev> <203391.rc1033526379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203391#discussion_r1035462978
X-GitHub-Login: winterqt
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

Removed.
