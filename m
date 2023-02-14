From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecation of `dhclient` breaks cloud-init's network-config.
Date: Tue, 14 Feb 2023 12:31:37 +0000
Message-ID: <215571.c1429675585@nixpkgs.nixlore.dev>
In-Reply-To: <215571@nixpkgs.nixlore.dev>
References: <215571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215571#issuecomment-1429675585
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also found this meta issue that tracks the deprecation of isc-dhcp-client across the board: https://bugs.launchpad.net/ubuntu/+source/maas/+bug/1717983. From there, I found this patchset that seems to replace dhclient with networked in cloud-init: https://code.launchpad.net/~smoser/cloud-init/+git/cloud-init/+merge/331664 (edit: just noticed 2017 in the patch date)
