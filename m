From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests: follow-up to the closure reduction PR
Date: Sun, 25 Oct 2020 12:00:14 +0000
Message-ID: <101598.c716136417@nixpkgs.nixlore.dev>
In-Reply-To: <101598@nixpkgs.nixlore.dev>
References: <101598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101598#issuecomment-716136417
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @andir yes, but do you think that `driverInteractive` is more explicit that `virtualisation.qemu.package = pkgs.qemu;`? From this line alone it's not clear what's going on.

You might have a good point there. So would it be clearer if we switched the `nixos-build-vms` expression to `driverInteractive` and just remove the explicit override in the `nix-build-vms` module?
