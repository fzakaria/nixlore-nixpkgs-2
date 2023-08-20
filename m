From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waydroid module needs ashmem
Date: Sun, 20 Aug 2023 06:41:42 +0000
Message-ID: <250302.c1685202093@nixpkgs.nixlore.dev>
In-Reply-To: <250302@nixpkgs.nixlore.dev>
References: <250302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250302#issuecomment-1685202093
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using `nixos-apple-silicon`, you'd be using their kernel. They have their own kernel config, it's not using nixpkgs's:
https://github.com/tpwrules/nixos-apple-silicon/blob/main/apple-silicon-support/packages/linux-asahi/config

This bug should be filed there.
