From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-smartctl-exporter: init at unstable-2020-11-14
Date: Sat, 18 Dec 2021 15:07:28 +0000
Message-ID: <147056.c997215261@nixpkgs.nixlore.dev>
In-Reply-To: <147056@nixpkgs.nixlore.dev>
References: <147056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147056#issuecomment-997215261
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `/dev/nvme0n1` instead of `/dev/nvme0`.

```
crw------- 1 root root 248, 0 17. Dez 15:31 /dev/nvme0
brw-rw---- 1 root disk 259, 0 17. Dez 15:31 /dev/nvme0n1
```
