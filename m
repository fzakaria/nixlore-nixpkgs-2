From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: add qtwayland as dependency
Date: Sun, 20 Aug 2023 22:46:22 +0000
Message-ID: <249937.c1685416284@nixpkgs.nixlore.dev>
In-Reply-To: <249937@nixpkgs.nixlore.dev>
References: <249937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249937#issuecomment-1685416284
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does that mean that every qt app that doesn't explicitly add `qtwayland` as a dependency runs through xwayland?

From https://wiki.archlinux.org/title/wayland#Qt and https://wiki.qt.io/QtWayland I would conclude that. I assume you want to say we should add it to qt5 itself.
