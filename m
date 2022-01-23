From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build with raspberry pi with flakes
Date: Sun, 23 Jan 2022 23:48:44 +0000
Message-ID: <156356.c1019594666@nixpkgs.nixlore.dev>
In-Reply-To: <156356@nixpkgs.nixlore.dev>
References: <156356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156356#issuecomment-1019594666
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flakes are largely a import syntax sugar, unless you're hitting a quirk of nixos-rebuild that has since been fixed, I suspect you might have an error in your configuration (since that error is coming out of your configured rpi bootloader option).

Can you please post the config/flake?
