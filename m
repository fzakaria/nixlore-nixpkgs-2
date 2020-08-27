From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad: 0.12.2 -> 0.12.3
Date: Thu, 27 Aug 2020 05:11:02 +0000
Message-ID: <96414.c681496453@nixpkgs.nixlore.dev>
In-Reply-To: <96414@nixpkgs.nixlore.dev>
References: <96414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96414#issuecomment-681496453
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bump to go 1.15 broke lots of stuff (e.g. syncthing and ipfs panicked on startup, kubernetes can't make SSL certs and start, the acme nixos-test broke). The go community apparently does not expect or plan for compiler version bumps, and it's absolutely a good idea to be more cautious about it like this.
