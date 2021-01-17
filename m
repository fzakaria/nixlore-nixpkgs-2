From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-readme: init at 3.2.0
Date: Sun, 17 Jan 2021 22:26:44 +0000
Message-ID: <109591.c761891469@nixpkgs.nixlore.dev>
In-Reply-To: <109591@nixpkgs.nixlore.dev>
References: <109591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109591#issuecomment-761891469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109591` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- cargo-readme: log was empty
```
these derivations will be built:
  /nix/store/1g35xl0vr1jbisswq323f22szl9ky1z6-060f2daaa2b2cf981bf490dc36bcc6527545ea03.patch.drv
  /nix/store/0cd3551xrkk6svmyqvx2zc61py4i0b2w-cargo-readme-3.2.0.drv
building '/nix/store/1g35xl0vr1jbisswq323f22szl9ky1z6-060f2daaa2b2cf981bf490dc36bcc6527545ea03.patch.drv'...

trying https://github.com/livioribeiro/cargo-readme/commit/060f2daaa2b2cf981bf490dc36bcc6527545ea03.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   886  100   886    0     0   2009      0 --:--:-- --:--:-- --:--:--  2013
hash mismatch in fixed-output derivation '/nix/store/n0x966l8nm7p5z44px1qgkl4z1fmyljl-060f2daaa2b2cf981bf490dc36bcc6527545ea03.patch':
  wanted: sha256:114laqw68b7zpsh99skr66lam64ls6r6rqidp5z443i2i2353w75
  got:    sha256:1swzgwhm4iwsxi04dbg3bkxs68zfm65c5v4rzi0anfix6a0hhl62
cannot build derivation '/nix/store/0cd3551xrkk6svmyqvx2zc61py4i0b2w-cargo-readme-3.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0cd3551xrkk6svmyqvx2zc61py4i0b2w-cargo-readme-3.2.0.drv' faile
```
