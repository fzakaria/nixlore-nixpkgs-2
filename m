From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Sun, 28 Mar 2021 16:20:33 +0000
Message-ID: <101864.c808919362@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-808919362
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * source URL: https://repo.nordvpn.com/deb/nordvpn/debian/pool/main/nordvpn-release_1.0.0_all.deb
> * license: unfree

all the mainstream VPN providers expect their users to install CLOSED SOURCE software
which is 100% ridiculous, given that openVPN and wireguard are open source protocols
and the only good reason for closed source is spyware and backdoors

all that the client must do is login and download keys for crypto (two http requests)
which can be implemented in like 100 lines of bash code

i recommend https://www.privateinternetaccess.com/ as VPN provider

they offer multiple open source clients
https://github.com/pia-foss/manual-connections
https://github.com/pia-foss/manual-connections#3rd-party-repositories
https://github.com/pia-foss/desktop
https://github.com/pia-foss/android

to get wireguard working, see https://github.com/NixOS/nixpkgs/pull/110197
