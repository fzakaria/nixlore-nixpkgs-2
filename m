From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Wed, 21 Sep 2022 20:59:38 +0000
Message-ID: <185825.rc976981039@nixpkgs.nixlore.dev>
In-Reply-To: <185825.rc975398624@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.rc975398624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r976981039
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
> @@ -0,0 +1,98 @@
> +{ lib
> +, stdenv
> +, pkgs

Is this ideal even with inputs that differ between packages? I can of course still do it, but the header list will be very long.
