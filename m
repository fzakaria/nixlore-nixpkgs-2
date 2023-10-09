From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.374 -> 0.375
Date: Mon, 09 Oct 2023 13:58:23 +0000
Message-ID: <259913.r1664517156@nixpkgs.nixlore.dev>
In-Reply-To: <259913@nixpkgs.nixlore.dev>
References: <259913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259913#pullrequestreview-1664517156
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Current vs this hwdata:
```console
╰─λ nix build nixpkgs#hwdata
╰─λ find result/ -type f
result/share/pkgconfig/hwdata.pc
result/share/hwdata/usb.ids
result/share/hwdata/pci.ids
result/share/hwdata/pnp.ids
result/share/hwdata/iab.txt
result/share/hwdata/oui.txt
result/lib/modprobe.d/dist-blacklist.conf
╰─λ nix build .#hwdata
╰─λ find result/ -type f
result/lib/modprobe.d/dist-blacklist.conf
result/share/hwdata/oui.txt
result/share/hwdata/pnp.ids
result/share/hwdata/iab.txt
result/share/hwdata/pci.ids
result/share/hwdata/usb.ids
result/share/pkgconfig/hwdata.pc
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
