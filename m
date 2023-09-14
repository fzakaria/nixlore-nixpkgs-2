From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.373 -> 0.374
Date: Thu, 14 Sep 2023 14:35:43 +0000
Message-ID: <253963.r1627049784@nixpkgs.nixlore.dev>
In-Reply-To: <253963@nixpkgs.nixlore.dev>
References: <253963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253963#pullrequestreview-1627049784
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff: https://github.com/vcrhonek/hwdata/compare/v0.373...v0.374

File tree:
```console
╰─λ git checkout nixpkgs-unstable
╰─λ git cherry-pick b998eaa96e6539cffd86057bba3fe8aed1b37470
╰─λ nix build .#hwdata
╰─λ find result/ -type f
result/lib/modprobe.d/dist-blacklist.conf
result/share/hwdata/iab.txt
result/share/hwdata/pnp.ids
result/share/hwdata/oui.txt
result/share/hwdata/usb.ids
result/share/hwdata/pci.ids
result/share/pkgconfig/hwdata.pc
```

LGTM

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
