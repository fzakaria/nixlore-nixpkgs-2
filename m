From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: 4.17.7 -> 4.18.5
Date: Sun, 23 Jul 2023 14:21:06 +0000
Message-ID: <244505.c1646852299@nixpkgs.nixlore.dev>
In-Reply-To: <244505@nixpkgs.nixlore.dev>
References: <244505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244505#issuecomment-1646852299
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build sambaFull

Fails for me, nixos x86_64

Seems to arise through the dependency chain `samba` -> `zfs-user` -> `ceph` ...
