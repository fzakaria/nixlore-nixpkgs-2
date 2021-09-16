From: "aexoxea" <aexoxea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/system/boot/luksroot.nix: Should I remove preLVM ?
Date: Thu, 16 Sep 2021 08:32:43 +0000
Message-ID: <98723.c920701494@nixpkgs.nixlore.dev>
In-Reply-To: <98723@nixpkgs.nixlore.dev>
References: <98723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98723#issuecomment-920701494
X-GitHub-Login: aexoxea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noting this is marked as stale, but...

I use this option (as do others, cf. #33565), and would prefer it not be removed until there is a solution that will allow LUKS-on-LVM setups to work without setting `boot.initrd.luks.devices.<name>.preLVM = false;`. Removing it without such a solution (and ideally an upgrade path) will leave users with such setups either unable to boot or unable to upgrade.

(Of course, if you just want to remove the comment itself, I'd be fine with that :smile:!)
