From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Sun, 25 Jul 2021 19:08:31 +0000
Message-ID: <126141.c886244724@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-886244724
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was this bisected to a known regression? Just hit that the other day and... I'm surprised we're not all hands on deck finding the cause of the regression.

This is a terrible first impression, and this got me concerned even for knowledgeable users. Why? Because I assumed first that my hardware was somehow broken and spent a good hour formatting, re-formatting, verifying the disk for defects, reading dmesg output. On a wild goose chase!

Relatedly, for bisecting, we should probably *first* figure out a valid test protocol as a NixOS test so we don't get a similar regression in the future.

EDIT: (I'm sorry if I missed an all-hands-on-deck kind of situation elsewhere)
