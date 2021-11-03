From: "SrTobi" <SrTobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Wed, 03 Nov 2021 07:39:15 +0000
Message-ID: <101864.c958712696@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-958712696
X-GitHub-Login: SrTobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I found out, that NordVPN actually supports OpenVpn.
It's not as great as the software in terms of automatically selecting a country or a good server for you,
but I don't have to install any additional software which is great.
See this page: https://nordvpn.com/de/ovpn/

**Be aware that ipv6 is not supported and thus may leak if you connect via ipv6.** I tried to disable ipv6 with `networking.enableIPv6 = false`, but that lead to all kinds of strange network problems :disappointed:
