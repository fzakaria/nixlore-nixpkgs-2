From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/generic-extlinux-compatible: Add specialisations to boot menu
Date: Wed, 28 Dec 2022 15:07:38 +0000
Message-ID: <207779.c1366718148@nixpkgs.nixlore.dev>
In-Reply-To: <207779@nixpkgs.nixlore.dev>
References: <207779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207779#issuecomment-1366718148
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why the word "variation"? Just having the name of the specialization in parentheses should be enough.
Though depending on the umber of specializations one has, moving them into sub menus might be preferable (depending on how those are rendered by u-boot and extlinux).

And those `date=` lines seem unused.
