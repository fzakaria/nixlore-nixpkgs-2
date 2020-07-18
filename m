From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 6.4.6 -> 6.10.2
Date: Sat, 18 Jul 2020 15:43:32 +0000
Message-ID: <93363.r451064938@nixpkgs.nixlore.dev>
In-Reply-To: <93363@nixpkgs.nixlore.dev>
References: <93363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93363#pullrequestreview-451064938
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 93363` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:
- bareos

- sortmerna

  7 packages built:
- blockbook

- ceph

- ceph-client

- libceph

- rocksdb

- rocksdb_lite

- samba4Full

`bareos` is already broken, `sortmerna` needs some fixes, for which I will do a PR.

I'll merge when ceph/samba tests are also successful.

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
