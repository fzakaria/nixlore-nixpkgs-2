From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: increase inotify user instances
Date: Sun, 13 Jun 2021 17:42:33 +0000
Message-ID: <112472.c860246582@nixpkgs.nixlore.dev>
In-Reply-To: <112472@nixpkgs.nixlore.dev>
References: <112472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112472#issuecomment-860246582
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
$ rg fs.inotify.max_user_instances
nixos/modules/services/x11/xserver.nix
669:    boot.kernel.sysctl."fs.inotify.max_user_instances" = mkDefault 524288;

nixos/modules/virtualisation/lxd.nix
170:      "fs.inotify.max_user_instances" = 1048576;
```
