From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: allow use without a disk image
Date: Thu, 16 Feb 2023 18:05:16 +0000
Message-ID: <206839.c1433501498@nixpkgs.nixlore.dev>
In-Reply-To: <206839@nixpkgs.nixlore.dev>
References: <206839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206839#issuecomment-1433501498
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your review!

I don't understand the rationale for using `optionalAttrs` and `//` here. Can you share an example of a config that you don't know how to represent with the implementation I propose?
