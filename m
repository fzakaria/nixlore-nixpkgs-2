From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: raise default `vm.max_map_count` to 1048576
Date: Sun, 18 Jun 2023 19:05:09 +0000
Message-ID: <238459.r1485175369@nixpkgs.nixlore.dev>
In-Reply-To: <238459@nixpkgs.nixlore.dev>
References: <238459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238459#pullrequestreview-1485175369
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, builds without issues nixos-unstable, checked with

```
cat /proc/sys/vm/max_map_count                                                      59.2s  Sun 18 Jun 2023 01:09:31 PM CST
1048576
```

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>
