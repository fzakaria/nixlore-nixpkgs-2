From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_mixer: add "dev" output
Date: Wed, 21 Sep 2022 02:52:07 +0000
Message-ID: <191779.c1253141841@nixpkgs.nixlore.dev>
In-Reply-To: <191779@nixpkgs.nixlore.dev>
References: <191779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191779#issuecomment-1253141841
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 33 packages failed to build:

I can't seem to repro some of these failures:

```
$ git rev-parse HEAD
d21052f9a2d830c16342c9cb72a62306fd3e782b
$ nix-build . -A python310Packages.pysdl2
/nix/store/mv4bidwlpd0naiwhg2fhbfsm760528sq-python3.10-PySDL2-0.9.11
$ nix-build . -A xivlauncher
/nix/store/bnqsjflsw6fqdy3hkb8y280x9xb47c7f-XIVLauncher-1.0.1.0
$ nix-build . -A playonlinux
/nix/store/n3dymrkb9zjcrj9b5g77ijflf76bv91b-playonlinux-4.4
$ nix-build . -A lutris
/nix/store/jv25hmkac1ks076hivfy1l7m9zrwvgpa-lutris
```
