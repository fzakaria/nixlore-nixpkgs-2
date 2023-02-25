From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos containers: boot race condition around copying the host's resolv.conf with DHCP
Date: Sat, 25 Feb 2023 06:35:00 +0000
Message-ID: <196370.c1445011284@nixpkgs.nixlore.dev>
In-Reply-To: <196370@nixpkgs.nixlore.dev>
References: <196370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196370#issuecomment-1445011284
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround seems to work fine for me. It looks like it could be applied for everyone instead of copying `/etc/resolv.conf` on start.
