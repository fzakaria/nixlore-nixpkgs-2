From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Tue, 21 Feb 2023 11:29:15 +0000
Message-ID: <217249.c1438319530@nixpkgs.nixlore.dev>
In-Reply-To: <217249@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#issuecomment-1438319530
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would be the best way to test all of this? Do I need to write some tests, and if so what do we want to actually test here? I really haven't had an opportunity to figure out testing just yet, so appreciate any help on this.

We have a bunch of tests in `nixos/tests`, which you can simply run by `nix-build`'ing them. Maybe a good way to start would be the `systemd-initrd-*` ones (make sure to confirm they did succeed before). That should give you an idea if there's any major regressions.
