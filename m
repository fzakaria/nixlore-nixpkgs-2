From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecation of `dhclient` breaks cloud-init's network-config.
Date: Thu, 09 Feb 2023 21:16:00 +0000
Message-ID: <215571.c1424850778@nixpkgs.nixlore.dev>
In-Reply-To: <215571@nixpkgs.nixlore.dev>
References: <215571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215571#issuecomment-1424850778
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, they just added a notice about the end of life into the package description. That will accomplish nothing.

https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1023595
https://salsa.debian.org/debian/isc-dhcp/-/merge_requests/5

I agree that opening an issue with canonical on launchpad is a fools errant. And cloud-init seems to have quite a bit of code around dhclient, which would need to be rewritten for e.g. dhcpcd.
