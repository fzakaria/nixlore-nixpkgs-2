From: "bernardoaraujor" <bernardoaraujor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Mon, 03 Jan 2022 20:33:24 +0000
Message-ID: <101864.c1004342394@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-1004342394
X-GitHub-Login: bernardoaraujor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Today I found out, that NordVPN actually supports OpenVpn. It's not as great as the software in terms of automatically selecting a country or a good server for you, but I don't have to install any additional software which is great. See this page: https://nordvpn.com/de/ovpn/
> 
> **Be aware that ipv6 is not supported and thus may leak if you connect via ipv6.** I tried to disable ipv6 with `networking.enableIPv6 = false`, but that lead to all kinds of strange network problems disappointed

@SrTobi could you expand on your comment?
when you say `ipv6 is not supported and thus may leak`, what do you mean, specifically?

I'm asking because I just migrated into a fresh nixOS setup, and I need to mix a nordvpn and wireguard (ipv6) tunnels.
I'm calculating the best approach for nordvpn, since it seems there's not yet any canonical solution to the problem
