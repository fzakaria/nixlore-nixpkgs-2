From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium stable 84.0.4147.125 crashes on startup
Date: Thu, 13 Aug 2020 14:44:11 +0000
Message-ID: <95319.c673520865@nixpkgs.nixlore.dev>
In-Reply-To: <95319@nixpkgs.nixlore.dev>
References: <95319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95319#issuecomment-673520865
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/NixOS/nixpkgs/commit/f527651a675deb387fcdaac8f1cdfba216869fe0:

@aszlig You mean, chromium bundles its own version of fontconfig 2.10, which  is still used inside chromium, and it stumbles over our fontconfig config? Wow.

In that case, could we provide a fontconfig 2.10-compatible config (and not build the optional fc caches), so we can keep `fontconfig_210` removed?
