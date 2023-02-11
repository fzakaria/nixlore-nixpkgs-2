From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: add IPv6rs option
Date: Sat, 11 Feb 2023 20:06:35 +0000
Message-ID: <215493.c1426866430@nixpkgs.nixlore.dev>
In-Reply-To: <215493@nixpkgs.nixlore.dev>
References: <215493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215493#issuecomment-1426866430
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does moving it back up break anything with your configuration/tests?

Shouldn't break anything.

> The recipe is generating a configuration that looks like this. I am not sure how dhcpcd precedence works.

It is possible that in your example the `noipv6rs` parameter only applies to the `enp1s0` interface.
