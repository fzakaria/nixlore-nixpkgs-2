From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Systemd shutdown ramfs fixup
Date: Sun, 24 Apr 2022 18:58:41 +0000
Message-ID: <170123.c1107897950@nixpkgs.nixlore.dev>
In-Reply-To: <170123@nixpkgs.nixlore.dev>
References: <170123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170123#issuecomment-1107897950
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I have it print something like `Syncing ZFS pools...` in case it causes people to worry about their shutdown taking some time?

Also, I *believe* this means we can get rid of the horrible `zfs set` hack here: https://github.com/NixOS/nixpkgs/blob/41b500b737e0ee3d9bfb4e0175d7d3bc88c59111/nixos/modules/tasks/filesystems/zfs.nix#L593-L609
