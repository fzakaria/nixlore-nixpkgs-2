From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: add keyScript option
Date: Sun, 22 Oct 2023 14:48:30 +0000
Message-ID: <251715.c1774114562@nixpkgs.nixlore.dev>
In-Reply-To: <251715@nixpkgs.nixlore.dev>
References: <251715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251715#issuecomment-1774114562
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@HexF Thank you for this PR. Can we maybe try to make it integrate neatly with #257525? My vision is that your `keyscript` option will allow for more general `zfs` unlocking than `clevis` does. In order to make it mergeable I'd remove all clevis related stuff and keep only the `keyscript` option. In a second time we can use your `keyscript` implementation to unlock `zfs` datasets with clevis. I see that you have an implementation for `systemd` stage 1, could you add one for scripted initrd?
