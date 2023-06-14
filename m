From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.370 -> 0.371
Date: Wed, 14 Jun 2023 14:07:22 +0000
Message-ID: <236958.r1479549826@nixpkgs.nixlore.dev>
In-Reply-To: <236958@nixpkgs.nixlore.dev>
References: <236958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236958#pullrequestreview-1479549826
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM: https://github.com/vcrhonek/hwdata/compare/v0.370...v0.371

As the changelog states, it only "Update pci, usb and vendor ids".

Tested: Building against nixpkgs-unstable generates the same file hierarchy:

```console
╰─λ find ./result/
./result/
./result/share
./result/share/pkgconfig
./result/share/pkgconfig/hwdata.pc
./result/share/hwdata
./result/share/hwdata/oui.txt
./result/share/hwdata/iab.txt
./result/share/hwdata/pnp.ids
./result/share/hwdata/pci.ids
./result/share/hwdata/usb.ids
./result/lib
./result/lib/modprobe.d
./result/lib/modprobe.d/dist-blacklist.conf
╰─λ find /nix/store/lyb695mrssjd7apgpxjgi2hkxc7kc44y-hwdata-0.370/
/nix/store/lyb695mrssjd7apgpxjgi2hkxc7kc44y-hwdata-0.370/
/nix/store/lyb695mrssjd7apgpxjgi2hkxc7kc44y-hwdata-0.370/share
/nix/store/lyb695mrssjd7apgpxjgi2hkxc7kc44y-hwdata-0.370/share/pkgconfig
/nix/store/lyb695mrssjd7apgpxjgi2hkxc7kc44y-hwdata-0.370/share/pkgconfig/hwdata.pc
/nix/store/lyb695mrssjd7apgpxjgi2hkxc7kc44y-hwdata-0.370/share/hwdata
/nix/store/lyb695mrssjd7apgpxjgi2hkxc7kc44y-hwdata-0.370/share/hwdata/usb.ids
/nix/store/lyb695mrssjd7apgpxjgi2hkxc7kc44y-hwdata-0.370/share/hwdata/pci.ids
/nix/store/lyb695mrssjd7apgpxjgi2hkxc7kc44y-hwdata-0.370/share/hwdata/iab.txt
/nix/store/lyb695mrssjd7apgpxjgi2hkxc7kc44y-hwdata-0.370/share/hwdata/pnp.ids
/nix/store/lyb695mrssjd7apgpxjgi2hkxc7kc44y-hwdata-0.370/share/hwdata/oui.txt
/nix/store/lyb695mrssjd7apgpxjgi2hkxc7kc44y-hwdata-0.370/lib
/nix/store/lyb695mrssjd7apgpxjgi2hkxc7kc44y-hwdata-0.370/lib/modprobe.d
/nix/store/lyb695mrssjd7apgpxjgi2hkxc7kc44y-hwdata-0.370/lib/modprobe.d/dist-blacklist.conf
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
