From: "brprice" <brprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Won't boot when root on raid0 with `boot.initrd.systemd=true`
Date: Tue, 24 Jan 2023 20:37:47 +0000
Message-ID: <199551.c1402614196@nixpkgs.nixlore.dev>
In-Reply-To: <199551@nixpkgs.nixlore.dev>
References: <199551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199551#issuecomment-1402614196
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `boot.initrd.services` not `boot.loader.services`. It's in `nixos/modules/tasks/swraid.nix`, there's a test for it in `nixos/tests/systemd-initrd-swraid.nix`.

As I understand it, this option will only have an effect if `boot.initrd.systemd.enable = true`, but this option is documented as "this is in very early development and is highly experimental", so I imagine most people are not running that.
