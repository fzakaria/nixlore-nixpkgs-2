From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecation of `dhclient` breaks cloud-init's network-config.
Date: Mon, 13 Feb 2023 11:44:42 +0000
Message-ID: <215571.c1427803627@nixpkgs.nixlore.dev>
In-Reply-To: <215571@nixpkgs.nixlore.dev>
References: <215571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215571#issuecomment-1427803627
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you take a look at Fedora and other distros?

Yeah, Fedora runs their own cloud-init they call [Ignition](https://coreos.github.io/ignition/). They do also package [cloud-init](https://src.fedoraproject.org/rpms/cloud-init), but its [depending on dhclient](https://src.fedoraproject.org/rpms/cloud-init/blob/rawhide/f/cloud-init.spec#_50) for its dhcp step, which Fedora seems to [run their own patchset](https://src.fedoraproject.org/rpms/dhcp/tree/rawhide) of.

I also know that Clear Linux runs their own version too, called [micro-config](https://github.com/clearlinux/micro-config-drive).
