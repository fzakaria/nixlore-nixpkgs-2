From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideAttrs on kernel derivation loses passthru values
Date: Mon, 01 Feb 2021 03:51:11 +0000
Message-ID: <111504.c770545336@nixpkgs.nixlore.dev>
In-Reply-To: <111504@nixpkgs.nixlore.dev>
References: <111504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111504#issuecomment-770545336
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow what a coincidence. I ran into this same problem today trying to adapt @thefloweringash's [port of lg-hammerhead](https://github.com/NixOS/mobile-nixos/pull/144) to work on Mobile NixOS's master :smile: (specifically with the `kernelWithDTB` wrapper).
