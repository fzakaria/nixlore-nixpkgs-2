From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tautulli: add option to open firewall
Date: Thu, 14 Apr 2022 22:02:00 +0000
Message-ID: <168465.c1099665004@nixpkgs.nixlore.dev>
In-Reply-To: <168465@nixpkgs.nixlore.dev>
References: <168465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168465#issuecomment-1099665004
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for doing this! You might get some pushback on opening firewall ports here though. I initially had this in the derivation and was talked into removing them.

I can find a 145 [openFirewall](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=openFirewall) options. Also in my opinion this is much cleaner than having `networking.firewall.allowedTCPPorts` with a lot of different ports, so you always have to check what I still needed. From a user perspective, this is also a lot simpler.
