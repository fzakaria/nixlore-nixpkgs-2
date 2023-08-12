From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems with tailscale and MagicDNS
Date: Sat, 12 Aug 2023 15:16:57 +0000
Message-ID: <247377.c1675960380@nixpkgs.nixlore.dev>
In-Reply-To: <247377@nixpkgs.nixlore.dev>
References: <247377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247377#issuecomment-1675960380
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tailscale is changing your resolv.conf

https://tailscale.com/kb/1235/resolv-conf/

This isnt a nixos issue

Have you tried setting 9.9.9.9 as your global dns in tailscale and enabling tailscale override local dns?

E.g. like so but for q9

https://tailscale.com/kb/1218/nextdns/
