From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Linux kernel updates 2023-07-05
Date: Thu, 06 Jul 2023 08:33:30 +0000
Message-ID: <241759.r1516035854@nixpkgs.nixlore.dev>
In-Reply-To: <241759@nixpkgs.nixlore.dev>
References: <241759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241759#pullrequestreview-1516035854
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails for me with

```
error: build of '/nix/store/pz9ha43a433sqdhn3zx9l8dmy16cr09i-linux-6.1.38.tar.xz.drv' on 'ssh-ng://tum-graham' failed: hash mismatch in fixed-output derivation '/nix/store/pz9ha43a433sqdhn3zx9l8dmy16cr09i-linux-6.1.38.tar.xz.drv':
         specified: sha256-RsrXEtJhojyOSDo7ebaoS5pfcxqJIckSffNa41zvHoA=
            got:    sha256-+aT5G2CffTMqXyvgGrhjNvoAFJ+ua9wZ8W+hn3iALUM=
copying path '/nix/store/0zzdkalc9crn0knpakckz0sasb8qzblx-linux-hardened-5.10.186-hardened1.patch' from 'ssh-ng://tum-graham'
error: builder for '/nix/store/pz9ha43a433sqdhn3zx9l8dmy16cr09i-linux-6.1.38.tar.xz.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/zxdnadb2m94hg49wmd5qilkj8q3qk3d0-linux-6.1.38.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l4yj5bvzhhaz0jndr7a2q9qbldr1dz2j-linux-6.1.38-modules.drv' failed to build
linux-config> building '/nix/store/35bijchbhr6sjyi3p3a5i3sqih8k3gwv-linux-config-5.10.186.drv' on 'ssh-ng://tum-graham'
error: 1 dependencies of derivation '/nix/store/4x2hk5kwfavng43jb3x11sjdqnhjri9i-nixos-system-machine-23.11pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/59k5aq5k3skrzr6yc6875ph7dq6priw7-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gzrvkz7dyjq2wa72z39v0mvsb8cf4a0s-nixos-test-driver-kernel-6.1.38.drv' failed to build
```
