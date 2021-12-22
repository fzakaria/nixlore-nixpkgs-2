From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: fix !enablePrivSep build, nixos/dhcpcd: assert if dhcpcd would crash
Date: Wed, 22 Dec 2021 21:51:11 +0000
Message-ID: <151795.c999902308@nixpkgs.nixlore.dev>
In-Reply-To: <151795@nixpkgs.nixlore.dev>
References: <151795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151795#issuecomment-999902308
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin no, this PR is entirely devoted to making sure that people *don't* change their allocators to something not supported by dhcpcd. it's not about supporting non-standard allocators, it's about making sure people don't end up with a broken system because they use one.

imo if anyone wants to change their system allocator (which the manual warns against!) and gets an error from the module, it's also on them to fix the problem somehow.
