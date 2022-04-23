From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonic-pi: use supercollider with sc3-plugins
Date: Sat, 23 Apr 2022 09:35:45 +0000
Message-ID: <169851.c1107441926@nixpkgs.nixlore.dev>
In-Reply-To: <169851@nixpkgs.nixlore.dev>
References: <169851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169851#issuecomment-1107441926
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] all depending packages build

##### Possible improvements

##### Comments

This is a semi-automatic executed nixpkgs-review with nixpkgs-review-checks extension. It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of nixpkgs-review pr 169851 run on x86_64-linux 1

1 package built:

- sonic-pi

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

sonic-pi:

got build log for '/nix/store/dp3n8k3ryiz8n1qd0ckpzc5apnbh90wh-sonic-pi-3.3.1' from 'daemon'
When evaluating attribute ‘sonic-pi’:
warning: build-tools-in-build-inputs
pkg-config is a build tool so it likely goes to nativeBuildInputs, not buildInputs.

Near pkgs/applications/audio/sonic-pi/default.nix:55:3:

────────────────────
   |
55 |   buildInputs = [
   |   ^
────────────────────

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
