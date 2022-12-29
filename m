From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 16.2.10 -> 17.2.5
Date: Thu, 29 Dec 2022 04:18:32 +0000
Message-ID: <206396.c1367062595@nixpkgs.nixlore.dev>
In-Reply-To: <206396@nixpkgs.nixlore.dev>
References: <206396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206396#issuecomment-1367062595
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 206396` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- ceph (ceph-dev)
- ceph-client
- ceph-csi
- libceph
- qemu_full
- sambaFull (samba4Full)

Edit: Building ceph again failed for me. Maybe it depends on the order of targets built/load on the build server. I built it a few times with `nix-build -A ceph --check --keep-failed` and it was not always good.
