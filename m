From: "AlyamanMas" <AlyamanMas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing KDE Plasma overrides user defined defaultFonts
Date: Mon, 07 Feb 2022 16:41:56 +0000
Message-ID: <157018.c1031677270@nixpkgs.nixlore.dev>
In-Reply-To: <157018@nixpkgs.nixlore.dev>
References: <157018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157018#issuecomment-1031677270
X-GitHub-Login: AlyamanMas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have the KDE fonts explicitly set to "serif" "sans serif" and "monospace"? Konsole also has its own font configuration separated from the globals.

It's not about KDE fonts, it's about system-wide fonts. For example `$ fc-match 'monospace'` always returns `Hack-Regular.ttf: "Hack" "Regular"` after installing KDE, and every app configured to use the system monospace font will now use Hack despite what defaults fonts I set in my `configuration.nix`. The whole point of setting `fonts.fontconfig.defaultFonts` in system configuration is to change system-wide fonts like monospace and installing KDE breaks that.
