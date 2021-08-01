From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inetutils: replace name with pname&version
Date: Sun, 01 Aug 2021 23:47:29 +0000
Message-ID: <132349.c890609088@nixpkgs.nixlore.dev>
In-Reply-To: <132349@nixpkgs.nixlore.dev>
References: <132349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132349#issuecomment-890609088
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132349` at 6d89e209 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- libvirt_5_9_0
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable

  2 packages failed to build:

- smartmontools <https://gist.github.com/a159a1cd39fd07430756de8370e53db7>
- tlp <https://gist.github.com/aa508cb56d38e3cacf5f8acb0002c147>

  67 packages skipped due to time constraints:

- bareos
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- collectd
- collectd-data
- diffoscope
- dnstwist
- docker-machine-kvm
- docker-machine-kvm2
- ...

  9 packages built successfully:

- bozohttpd
- bozohttpd-minimal
- grml-zsh-config
- inetutils
- libvirt
- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages.zfsUnstable ,linuxPackages_5_10.zfs ,linuxPackages_5_10.zfsStable ,linuxPackages_5_10.zfsUnstable)
- python38Packages.whois
- python39Packages.whois
- zfs (zfsStable ,zfsUnstable)

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/inetutils/default.nix:17:5:
```
   |
17 |     ./whois-Update-Canadian-TLD-server.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/inetutils/default.nix:18:5:
```
   |
18 |     ./service-name.patch
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
