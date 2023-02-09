From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecation of `dhclient` breaks cloud-init's network-config.
Date: Thu, 09 Feb 2023 21:40:28 +0000
Message-ID: <215571.c1424874731@nixpkgs.nixlore.dev>
In-Reply-To: <215571@nixpkgs.nixlore.dev>
References: <215571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215571#issuecomment-1424874731
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am honestly considering building mini-script which could generate the same network setup as cloud-init does, but without using `dhclient`.

This could let you set `network: disabled` in cloud-init, and still have networking set up by the mini-script. But this is not a good solution to the core issue.
