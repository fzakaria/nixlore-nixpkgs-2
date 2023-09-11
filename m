From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "[Backport release-23.05] linux: fix hash for 6.5.2"
Date: Mon, 11 Sep 2023 01:31:40 +0000
Message-ID: <254479.c1713023829@nixpkgs.nixlore.dev>
In-Reply-To: <254479@nixpkgs.nixlore.dev>
References: <254479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254479#issuecomment-1713023829
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build . -A linux_6_5
these 3 derivations will be built:
  /nix/store/y0vfxnwm3cnqscxih29lk5i112khiksh-linux-6.5.1.tar.xz.drv
  /nix/store/xlgclgpz8pmvf84xagbl1kcsndamjm3r-linux-config-6.5.1.drv
  /nix/store/vj7sr5l363vnxkmqwb5v7axb0ss6y8ny-linux-6.5.1.drv
building '/nix/store/y0vfxnwm3cnqscxih29lk5i112khiksh-linux-6.5.1.tar.xz.drv'...

trying https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.5.1.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  132M  100  132M    0     0  11.4M      0  0:00:11  0:00:11 --:--:-- 12.0M
error: hash mismatch in fixed-output derivation '/nix/store/y0vfxnwm3cnqscxih29lk5i112khiksh-linux-6.5.1.tar.xz.drv':
         specified: sha256-ICfhQFfVaK093BANrfTIhTpJsDEnBHimHYj2ARVyZQ8=
            got:    sha256-I3Zd1EQlRizZKtvuUmcGCP1/P9GDqDslunp7SIPQRRs=
error: 1 dependencies of derivation '/nix/store/vj7sr5l363vnxkmqwb5v7axb0ss6y8ny-linux-6.5.1.drv' failed to build
```
