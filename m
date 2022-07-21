From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821ce: unstable-2021-11-19 -> unstable-2022-06-01
Date: Thu, 21 Jul 2022 09:58:57 +0000
Message-ID: <179380.c1191289355@nixpkgs.nixlore.dev>
In-Reply-To: <179380@nixpkgs.nixlore.dev>
References: <179380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179380#issuecomment-1191289355
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming that this is for the USB driver and the in-kernel one is only PCIE, but maybe IvarWithoutBones has a better explanation.

In general having the drivers in-kernel is much preferred over having them out-of-tree.
