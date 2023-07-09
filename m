From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-06
Date: Sun, 09 Jul 2023 05:11:51 +0000
Message-ID: <241951.c1627607175@nixpkgs.nixlore.dev>
In-Reply-To: <241951@nixpkgs.nixlore.dev>
References: <241951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241951#issuecomment-1627607175
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not a blocker, but some `linbox` tests [started to fail](https://hydra.nixos.org/build/226862810/nixlog/2/tail) with a buffer overflow.  That's surely due to the [new fortification level](https://github.com/NixOS/nixpkgs/pull/224822) and could be worked around by downgrading the fortification, but it might indicate a bug in non-test code, too.  Maintainers: @timokau, @7c6f434c, @collares.  (I found nothing at a quick search.)
