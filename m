From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCPD service times out multiple times during boot, postponing it by more than a minute
Date: Tue, 19 Jan 2021 08:03:47 +0000
Message-ID: <109839.c762671467@nixpkgs.nixlore.dev>
In-Reply-To: <109839@nixpkgs.nixlore.dev>
References: <109839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109839#issuecomment-762671467
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work again, if you replace  `networking.interfaces.wlp3s0.useDHCP = true` by `networking.interfaces.wlan0.useDHCP = true`?
