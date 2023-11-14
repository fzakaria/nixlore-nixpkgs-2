From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Tue, 14 Nov 2023 13:49:32 +0000
Message-ID: <260241.c1810238786@nixpkgs.nixlore.dev>
In-Reply-To: <260241@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#issuecomment-1810238786
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not a big fan of how intrusive supporting XBOOTLDR is, it seems fragile

@RaitoBezarius Can you say more on why you think it's fragile. The changes are a little intrusive, yes. especially in `make-disk-image.nix`, which need to setup two boot partitions instead of one. However, I think the code is well isolated behind the configured flag. I also think anyone should be able to quickly catch on what's happening if they understand the rest of the code.

And yeah I'm planning to stick around and help out as needed.
