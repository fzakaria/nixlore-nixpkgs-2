From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages_5_4_hardened.kernel: fix broken KConfig
Date: Mon, 05 Jun 2023 13:45:20 +0000
Message-ID: <235027.c1576837556@nixpkgs.nixlore.dev>
In-Reply-To: <235027@nixpkgs.nixlore.dev>
References: <235027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235027#issuecomment-1576837556
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `rtl8821ce` and `rtl8188eus-aircrack` mark kernel 5.4 hardened as broken, but I believe it is no longer the case after this PR gets merged.

Quite a few modules are explicitly marked as broken on just `5_4_hardened`, so there are probably more to check.
