From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support more network interface types in systemd-initrd
Date: Fri, 23 Feb 2024 16:15:35 +0000
Message-ID: <251388.c1961612311@nixpkgs.nixlore.dev>
In-Reply-To: <251388@nixpkgs.nixlore.dev>
References: <251388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251388#issuecomment-1961612311
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can take part of this one on. I've done

* bc7a939ced9c nixos/networkd: add [IPVLAN] and [IPVTAP] configuration options to systemd.netdev files
* 7686f24675e8 nixos/networkd: add ipvtap kind to netdev and IPVTAP= to network

and I can do these.

How many of these do we need NixOS tests for, vs. getting them just generated and expressible in the NixOS module?
