From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragnarwm: init at 1.3.1
Date: Wed, 16 Aug 2023 16:54:22 +0000
Message-ID: <247909.c1680954980@nixpkgs.nixlore.dev>
In-Reply-To: <247909@nixpkgs.nixlore.dev>
References: <247909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247909#issuecomment-1680954980
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: license:

> Ragnar is using the GNU general public v3.0 license

I would understand that response more as `gpl3Only` than `gpl3Plus`, so I've also asked for further clarification.

---

Would it be possible for you to write a VM test? That way, there's some easily testable insurance that changes don't break basic functionalities of the WM.

You can take a look at the tests for [herbstluftwm](https://github.com/NixOS/nixpkgs/blob/b354b3cd3a677c4e7462577e73b6b94a156b3e03/nixos/tests/herbstluftwm.nix) or [i3](https://github.com/NixOS/nixpkgs/blob/d036abd411bbce4b4e30e081e9ab7a94e012e6a9/nixos/tests/i3wm.nix) for some relatively simple ones. The tests are registered [in `nixos/tests/all-tests.nix`](https://github.com/NixOS/nixpkgs/blob/c72815391d85b2e2068088cc180744d4990512b0/nixos/tests/all-tests.nix#L345), and you can add them as package tests [like so](https://github.com/NixOS/nixpkgs/blob/caac0eb6bdcad0b32cb2522e03e4002c8975c62e/pkgs/applications/window-managers/herbstluftwm/default.nix#L92-L94).

If you can't do it then that's fine, but especially for a WM that'd be great to have.
