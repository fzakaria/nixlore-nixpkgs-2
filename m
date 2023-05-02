From: "javier-fuentes" <javier-fuentes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tor-browser] Proxy server refusing connections
Date: Tue, 02 May 2023 10:17:50 +0000
Message-ID: <219750.c1531224973@nixpkgs.nixlore.dev>
In-Reply-To: <219750@nixpkgs.nixlore.dev>
References: <219750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219750#issuecomment-1531224973
X-GitHub-Login: javier-fuentes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue. I'm using TBB with firejail and I have to apply the workaround at every restart. TBB creates the _~/.tor-browser/_ folder but not a profile inside (this wouldn't be a problem for me if connection works out of the box).

_about:config_ -> _network.proxy.socks_ = _file:///run/user/1000/Tor/socks.socket_

tor-browser-bundle-bin 12.0.5
firejail-0.9.72
nixos-unstable
