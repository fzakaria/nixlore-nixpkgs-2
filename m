From: "purefan" <purefan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ferdium: Discord -> RTC-connecting
Date: Mon, 03 Jul 2023 22:03:21 +0000
Message-ID: <238961.c1619194649@nixpkgs.nixlore.dev>
In-Reply-To: <238961@nixpkgs.nixlore.dev>
References: <238961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238961#issuecomment-1619194649
X-GitHub-Login: purefan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for joining in the conversation @magnouvean ! 
Another option I was considering is to open those ports but only for the specific IP/IPs that discord uses, something like, in iptables it would be something like:

`iptables --append OUTPUT --protocol udp --src 127.0.0.1 --dst 11.11.11.11 --jump ACCEPT`

but [according to this](https://streamersplaybook.com/what-port-does-discord-use/), discord doesnt publish their IPs
