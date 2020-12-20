From: "r3v2d0g" <r3v2d0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Merge ungoogled-chromium back into the chromium expressions
Date: Sun, 20 Dec 2020 21:11:55 +0000
Message-ID: <106475.c748671451@nixpkgs.nixlore.dev>
In-Reply-To: <106475@nixpkgs.nixlore.dev>
References: <106475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106475#issuecomment-748671451
X-GitHub-Login: r3v2d0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @primeos! It seems your last commit is now making my configuration throw an error at me (`Google Chrome is not supported for the ungoogled-chromium channel.`) when trying to install the `ungoogled-chromium` package :/.

Edit: this only happens when I'm overriding `pkgs.ungoogled-chromium` to set `enableWideVine` to `true`. I think this line is to blame: https://github.com/NixOS/nixpkgs/blob/a333985d59dd190f7b3dd96c862962fc8a09c5fd/pkgs/applications/networking/browsers/chromium/default.nix#L73
