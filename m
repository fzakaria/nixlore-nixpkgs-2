From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.linux-pam: Remove no longer necessary musl patches.
Date: Tue, 09 Feb 2021 03:53:45 +0000
Message-ID: <112453.c775642626@nixpkgs.nixlore.dev>
In-Reply-To: <112453@nixpkgs.nixlore.dev>
References: <112453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112453#issuecomment-775642626
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with:
```sh
nix-build -E '(import <nixpkgs> {}).pkgsStatic.parted.override { lvm2 = null; }'
```
which uses this.
