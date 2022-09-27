From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Tue, 27 Sep 2022 22:07:30 +0000
Message-ID: <182618.c1260103375@nixpkgs.nixlore.dev>
In-Reply-To: <182618@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#issuecomment-1260103375
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info, I tried your commit and could not reproduce it. Then I remembered I stripped down the configuration to make bisection faster. It turned out that Flatpak 1.14.0 installs [`share/fish/vendor_conf.d/flatpak.fish`](https://github.com/flatpak/flatpak/blob/a88d97179263bf4e1b2458b26c6953d7e0004a9f/profile/flatpak.fish), which is probably the culprit.
