From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn3: Add support for systemd-resolved
Date: Sat, 18 Nov 2023 15:49:12 +0000
Message-ID: <242371.c1817542603@nixpkgs.nixlore.dev>
In-Reply-To: <242371@nixpkgs.nixlore.dev>
References: <242371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242371#issuecomment-1817542603
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I'm aware the only way would be to split it up into multiple packages because only the default flags get build and pushed by hydra. :(

You can try asking in the `#dev:nixos.org` matrix-room if some one there has another idea to get it in the cache since doing a second package is somewhat meh.
