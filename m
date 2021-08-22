From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Sun, 22 Aug 2021 13:42:20 +0000
Message-ID: <131618.c903271094@nixpkgs.nixlore.dev>
In-Reply-To: <131618@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#issuecomment-903271094
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `/var/empty/usr` issue isn't entirely new. It also happens on current master: https://hydra.nixos.org/build/150468269/log
It is likely unrelated. Systemd actually ignored the return value of `base_filesystem_create` for new namespaces.
