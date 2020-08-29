From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad-vpn 2020.5 broken
Date: Sat, 29 Aug 2020 18:52:58 +0000
Message-ID: <91923.c683329117@nixpkgs.nixlore.dev>
In-Reply-To: <91923@nixpkgs.nixlore.dev>
References: <91923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91923#issuecomment-683329117
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`networking.iproute2.enable = true;` fixed this particular issue for me, works with wireguard too.

In case it's any help, my full config is here: https://github.com/shazow/nixfiles/blob/fb222c4afb57503174afc14c9570ce93d15bba67/shazowic-beast.nix#L44-L47
