From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Aarch64 SD images missing pi-zero-2.dtb file require to boot.
Date: Sat, 05 Aug 2023 15:55:34 +0000
Message-ID: <216886.c1666540253@nixpkgs.nixlore.dev>
In-Reply-To: <216886@nixpkgs.nixlore.dev>
References: <216886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216886#issuecomment-1666540253
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For wifi I observed everytime I got a message in `journalctl -b -u dhcpcd` relating to expiring ipv6 my wifi would go down...  not sure if what you've got is related, but this workaround did the trick for me:


https://github.com/NixOS/nixpkgs/issues/87802#issuecomment-628536317
