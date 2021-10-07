From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: crash loop on start inside vmware guest
Date: Thu, 07 Oct 2021 02:45:45 +0000
Message-ID: <140513.c937399185@nixpkgs.nixlore.dev>
In-Reply-To: <140513@nixpkgs.nixlore.dev>
References: <140513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140513#issuecomment-937399185
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I am relatively new to Pantheon packaging and cannot find out the real issue so far. And sadly, while I am using Pantheon daily I cannot reproduce this issue (both on my physical machine and on QEMU via `nixos-rebuild build-vm`) and I think [related NixOS test](https://github.com/NixOS/nixpkgs/runs/3751164653) should fail if this is 100% reproducible as it contains a check [in logging in](https://github.com/NixOS/nixpkgs/blob/ea4524e6cc7761c3cc271233fa97b5e7473f760a/nixos/tests/pantheon.nix#L27-L39).

I currently have no idea besides trying to reproduce the issue in elementary OS 6 (to make sure this is not upstream issue) and try to use a different version of mutter and gnome-settings-daemon (to make sure this is not caused by 3.38 binding generation like #139404, to be honest I am not sure if this is really related in this case though), apologize for that.
