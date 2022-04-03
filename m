From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.05 Feature Freeze
Date: Sun, 03 Apr 2022 19:38:55 +0000
Message-ID: <167025.c1086934675@nixpkgs.nixlore.dev>
In-Reply-To: <167025@nixpkgs.nixlore.dev>
References: <167025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167025#issuecomment-1086934675
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For GNOME, we will want to include

- [x] https://github.com/NixOS/nixpkgs/pull/166298
- [x] https://github.com/NixOS/nixpkgs/pull/166096

And there are still some annoying regression. For some of them, we expect them to be fixed in GNOME 42.1 ([April 23](https://wiki.gnome.org/FortyTwo)).

- [x] One of those makes GNOME Shell crash when clicking close button in window overview (Activities): https://gitlab.gnome.org/GNOME/gnome-shell/-/issues/5137 so we would want to update at least Shell and Mutter to 42.1. https://github.com/NixOS/nixpkgs/pull/171904
- [ ] Some NetworkManager VPN plug-ins do not support GTK 4 so when one tries to configure them in GNOME Settings, they will only see `(Error: unable to load VPN connection editor)`. Not sure what to do about that. Perhaps we could merge https://github.com/NixOS/nixpkgs/pull/164531 and do not include them by default, since they are unmaintained any way.

----

For docs, we want:

- [x] https://github.com/NixOS/nixpkgs/pull/166509
