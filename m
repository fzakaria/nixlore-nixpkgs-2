From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: fix patchShebangs & build
Date: Tue, 16 Feb 2021 20:36:37 +0000
Message-ID: <113333.c780102605@nixpkgs.nixlore.dev>
In-Reply-To: <113333@nixpkgs.nixlore.dev>
References: <113333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113333#issuecomment-780102605
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the nixos tests on staging-next. LGTM.

```
❯ nix-build -A busybox
/nix/store/kbz9qzjqkv2x5y4gkxcqgjfj8d0y0adh-busybox-1.32.1
❯ nix-build nixos/tests/knot.nix
/nix/store/8cl3k1rq5jpq0q3li9niy5i746c8jncb-vm-test-run-knot
```
