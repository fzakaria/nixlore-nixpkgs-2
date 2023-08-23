From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.ruamel-base: add pythonNamespaces to remove nspkg.pth file
Date: Wed, 23 Aug 2023 01:57:21 +0000
Message-ID: <250830.c1689147112@nixpkgs.nixlore.dev>
In-Reply-To: <250830@nixpkgs.nixlore.dev>
References: <250830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250830#issuecomment-1689147112
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I have removed `pythonNamespaces` in `ruamel-{yaml,yaml-clib}` packages.

This hook seems a little hard to discover, and I found it only by searching `nspkg.pth` in the full nixpkgs repository. Maybe we should mention it in nixpkgs or wiki? I can create another PR for it.
