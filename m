From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fragments: 2.0.2 -> 2.1, mark as broken
Date: Sun, 05 Mar 2023 12:42:12 +0000
Message-ID: <218310.c1455081075@nixpkgs.nixlore.dev>
In-Reply-To: <218310@nixpkgs.nixlore.dev>
References: <218310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218310#issuecomment-1455081075
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it uses the `libadwaita v0.2.0-alpha.3` crate and although I do not see any breaking changes to relevant widgets in [libadwaita changelog](https://gitlab.gnome.org/GNOME/libadwaita/-/blob/1.2.3/NEWS) and the Flatpak [targets GNOME 43](https://github.com/flathub/de.haeckerfelix.Fragments/blob/4c35b7eadc95fd10b2e37c7165754b6e990c7af3/de.haeckerfelix.Fragments.json#L4), which is what we also have, it might be worth it to try to bump the lockfile to [0.2.1](https://crates.io/crates/libadwaita/0.2.1).
