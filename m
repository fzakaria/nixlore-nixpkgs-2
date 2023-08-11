From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Fri, 11 Aug 2023 23:26:39 +0000
Message-ID: <234615.rc1291865015@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1291865015
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix

Please describe other changes in the `nixos/dconf: refractor` commit message as well, the commit mixes so many changes it is difficult to decode them. Also typo ref**r**actor.

From what I see:

- `profiles` option now accepts packages in addition to paths.
- `profiles` option is no longer internal.
- `cfgdir` definition has been inlined.
- pulled `GIO_EXTRA_MODULES` inside `mkif`.
- removed pointless comments with section headings.
- defined profiles are now turned into package, allowing to simplify the db update logic.
