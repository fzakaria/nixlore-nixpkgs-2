From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ns-usbloader: init at 7.0
Date: Sat, 29 Jul 2023 08:46:48 +0000
Message-ID: <245931.c1656632688@nixpkgs.nixlore.dev>
In-Reply-To: <245931@nixpkgs.nixlore.dev>
References: <245931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245931#issuecomment-1656632688
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Seeing as 13dd515a921667b798a30823b888e9a2135a480b (#238746) updated the `mvnHash`s for all `buildMavenPackage`s in nixpkgs for a maven upgrade, it seems that this package is not exclusively struggling with bad version pinning.

However, im curious for why aarch64 fails, as it is based on the exact same inputs, but fails. :thinking:
