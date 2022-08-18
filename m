From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Thu, 18 Aug 2022 19:03:07 +0000
Message-ID: <186963.c1219840573@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1219840573
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because you mentionned it:
```
nix-repl> nixosConfigurations.nixos-macbook.config.boot.initrd.systemd.contents."/lib/firmware"           
error: attribute '/lib/firmware' missing
```
No idea if it'll help you :)
