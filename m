From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update wayland 1.18.0 -> 1.19.0
Date: Fri, 12 Feb 2021 07:01:25 +0000
Message-ID: <112864.c778017864@nixpkgs.nixlore.dev>
In-Reply-To: <112864@nixpkgs.nixlore.dev>
References: <112864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112864#issuecomment-778017864
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it myself, but it seems that something with the applied patches goes wrong?

```
building '/nix/store/g8wrdrlqfnpm36wx7dqawk73aax553iz-wayland-1.19.0.drv'...

trying https://github.com/swaywm/wlroots/archive/5e19e0053a5800252a27ce127fd015d641ee2e9e.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
unpacking sources
unpacking source archive /nix/store/f2xgdv25jkv2rd2i00z2c1iza3n0jac2-wayland-1.19.0.tar.xz
source root is wayland-1.19.0
setting SOURCE_DATE_EPOCH to timestamp 1611766152 of file wayland-1.19.0/src/wayland-version.h
patching sources
applying patch /nix/store/4m12lw220plcb5wnk86j6pjs9qp6rnlc-e53e0edf0f892670f3e8c5dd527b3bb22335d32d.patch
patching file doc/publican/meson.build
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file doc/publican/meson.build.rej
builder for '/nix/store/g8wrdrlqfnpm36wx7dqawk73aax553iz-wayland-1.19.0.drv' failed with exit code 1
cannot build derivation '/nix/store/0p6ls1gpni8lnw8sz7w3wvaqpka7b690-wlroots-0.12.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0p6ls1gpni8lnw8sz7w3wvaqpka7b690-wlroots-0.12.0.drv' failed

```
