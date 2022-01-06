From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: 1.8-850 -> 1.8-880
Date: Thu, 06 Jan 2022 11:20:11 +0000
Message-ID: <152251.c1006494014@nixpkgs.nixlore.dev>
In-Reply-To: <152251@nixpkgs.nixlore.dev>
References: <152251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152251#issuecomment-1006494014
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's firewall! `sudo systemctl stop firewall` and Roon Remote can connect.

Ah, interesting :)

Can you try stealing my firewall rules and seeing if it fixes it?

https://github.com/lovesegfault/nix-config/blob/09602aa096cac83ab92aa770889c925bd44836be/hosts/bohr/default.nix#L63
