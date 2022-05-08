From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building gnome failed
Date: Sun, 08 May 2022 15:28:46 +0000
Message-ID: <171760.c1120438472@nixpkgs.nixlore.dev>
In-Reply-To: <171760@nixpkgs.nixlore.dev>
References: <171760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171760#issuecomment-1120438472
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> meson.build:62:0: �[1;31mERROR:�[0m Dependency "tracker-control-2.0" not found, tried pkgconfig

For the build log you posted, gnome-documents has been [archived](https://gitlab.gnome.org/Archive/gnome-documents) on upstream and marked as broken in Nixpkgs because it does not support Tracker 3 so the build failure is expected.

https://github.com/NixOS/nixpkgs/blob/72cce37c479161163a436a9a2ee642532856790d/pkgs/desktops/gnome/apps/gnome-documents/default.nix#L120
