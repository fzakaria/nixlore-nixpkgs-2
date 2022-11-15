From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/28] Cinnamon 5.6
Date: Tue, 15 Nov 2022 14:49:45 +0000
Message-ID: <201328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201328
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update:**
Please also read https://www.linuxmint.com/rel_vera_cinnamon_whatsnew.php

---

This PR updates Cinnamon to 5.6, which is part of Linux Mint 21.1.

#### Lots of cosmetic changes!

Cosmetic changes are "design changes" (e.g. what theme, color, etc to use). Those changes are made by Linux Mint and we don't do random modifications, report to upstream if you don't like the changes. For items marked with *, you are only affected if you didn't set the related keys explicitly before and you can go back to old settings by using `gsettings`.

The following change set are generated from mint-artwork 1.6.5, cinnamon-common 5.6.2, nemo 5.6.0, mint-y-icons 1.6.3, things can still change in follow-up updates.

- The default cursor theme is now a mint-modified Bibata-Modern-Classic (see [this issue](https://github.com/ful1e5/Bibata_Cursor/issues?q=Linux+Mint%2C+sponsoring+and+pull+requests)), provided by mint-artwork. See change log from [mint-artwork](http://packages.linuxmint.com/pool/main/m/mint-artwork/) (download the `*.tar.xz` file and go to `debian/` folder) for more info. Note that we are removing `vanilla-dmz` from the module.
- \* The default GTK theme and icon theme is now Mint-Y-Aqua, it is changed by mint-artwork.
- \* Home/trash/network desktop icons are no longer presented on desktop, this is announced in [Sep news](https://blog.linuxmint.com/?p=4408), still changed by mint-artwork.
- Nemo no longer highlight selected icons, this is announced in [Oct news](https://blog.linuxmint.com/?p=4424), changed by https://github.com/linuxmint/nemo/commit/fdd47db7a7399ae12e21912fa33bd81cd1ba0eac.
- \* There is a new cornerbar applet that replaces show-desktop, changed by https://github.com/linuxmint/cinnamon/commit/cd47f9aef5c383a108c5f77098d3c602b2e0bc86.
- The places icon set has been switched to a Papirus based one, now you might see yellow folder icons everywhere, changed by https://github.com/linuxmint/mint-y-icons/commit/7f804620de2955d7d91e60ddfa1bdfb1fcd967b0.
- The Mint-Y-Yellow theme is gone, changed by https://github.com/linuxmint/mint-y-icons/commit/41fcdb33cd845861e14ab595d0c27259b50459b9.

If some of your settings are "changed" / "broken" after this update, reconfigure them in the cinnamon-settings app.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201328
base-commit: 5adec5a79db9b5ba0f22e1b527572f7bffdde7e9
