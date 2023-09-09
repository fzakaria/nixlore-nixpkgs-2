From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwd: declarative wireless networks
Date: Sat, 09 Sep 2023 00:14:44 +0000
Message-ID: <111252.c1712353558@nixpkgs.nixlore.dev>
In-Reply-To: <111252@nixpkgs.nixlore.dev>
References: <111252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111252#issuecomment-1712353558
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could certainly be cleaned up, use a function to DRY, etc, but here's what I'm doing for declarative IWD networks. It works fine.

(The plaintext network is defunct/retired, and the psk is already leaked other places in the repo, don't judge too harshly.)

https://github.com/colemickens/nixcfg/blob/b8accd1c25d3df273a501f55673021aaf264d77a/mixins/iwd-networks.nix
