From: "Pascal-Vtx" <Pascal-Vtx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LXD is not using nftables
Date: Thu, 10 Mar 2022 17:03:11 +0000
Message-ID: <163565.c1064291845@nixpkgs.nixlore.dev>
In-Reply-To: <163565@nixpkgs.nixlore.dev>
References: <163565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163565#issuecomment-1064291845
X-GitHub-Login: Pascal-Vtx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, I think the issue is more complex than I though .

I am not using the `networking.nftables.enable` option ; that should explain why LXD is not using nftables in that case.
Also, I have new issues since I added `nftables` to LXD  wrapper ;  like DHCP not working for new containers.
