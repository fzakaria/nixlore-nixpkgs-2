From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: increase compatiblity range (to linux 6.2)
Date: Fri, 31 Mar 2023 10:05:43 +0000
Message-ID: <220882.c1491671223@nixpkgs.nixlore.dev>
In-Reply-To: <220882@nixpkgs.nixlore.dev>
References: <220882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220882#issuecomment-1491671223
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I'm now running into~

```
ERROR: modpost: GPL-incompatible module zfs.ko uses GPL-only symbol 'bio_start_io_acct'
ERROR: modpost: GPL-incompatible module zfs.ko uses GPL-only symbol 'bio_end_io_acct_remapped'
```

~with `pkgs.linuxPackages_latest` on current nixos-unstable channel (9a6aabc4740790ef3bbb246b86d029ccf6759658) on `x86_64-linux`.~

**Edit:** never mind, I accidentally wasn't on the zfs unstable package.
