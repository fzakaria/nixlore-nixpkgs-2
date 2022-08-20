From: "crinklywrappr" <crinklywrappr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflare-warp: init
Date: Sat, 20 Aug 2022 05:53:15 +0000
Message-ID: <168092.c1221239150@nixpkgs.nixlore.dev>
In-Reply-To: <168092@nixpkgs.nixlore.dev>
References: <168092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168092#issuecomment-1221239150
X-GitHub-Login: crinklywrappr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I performed the following troubleshooting steps, one at a time.

- disabled nixos firewall
- pointed home router to 1.1.1.1 (instead of adguard home)
- disabled networkmanager
- switched to [the service definitions in this PR](https://github.com/NixOS/nixpkgs/blob/ba0e1d31f9c28342c0eb9007e5609e56ed76697d/nixos/modules/services/networking/cloudflare-warp.nix) (changed only to use the package in this PR)

the service reported `warp=plus` briefly after I disabled the firewall and then disconnected.  I rebooted multiple times w/ no successful connection.

The logs continue to report the warnings, errors, and debug messages I shared earlier.
