From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_modemmanager:_1.18.12_=E2=86=92_1.20.4?=
Date: Sun, 12 Feb 2023 13:34:00 +0000
Message-ID: <214086.c1427034989@nixpkgs.nixlore.dev>
In-Reply-To: <214086@nixpkgs.nixlore.dev>
References: <214086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214086#issuecomment-1427034989
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, 233dac2934f685e87e3f9a6480c3b66027c069b2 doesn't build for me on x86_64-linux.  I wonder how OfBorg managed it…

```
modemmanager> Installation failed due to insufficient permissions.
modemmanager> Attempting to use polkit to gain elevated privileges...
modemmanager> pkexec must be setuid root
modemmanager> FAILED: meson-internal__install
modemmanager> /nix/store/754p0izaawcr1v28i0k3xbbj2r3m27n2-meson-0.64.1/bin/meson install --no-rebuild
modemmanager> ninja: build stopped: subcommand failed.
error: build of '/nix/store/3yzwywmxb3hkcsqpsc1s58lrq63lfnlk-modemmanager-1.20.4.drv' failed
```
