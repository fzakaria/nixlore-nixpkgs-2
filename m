From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: mark broken on Darwin
Date: Wed, 30 Sep 2020 20:11:28 +0000
Message-ID: <99195.c701618596@nixpkgs.nixlore.dev>
In-Reply-To: <99195@nixpkgs.nixlore.dev>
References: <99195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99195#issuecomment-701618596
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `darwin` to the list of supported platforms to both `gspell`, `libhandy` and `fractal`.

One of the transitive dependencies of `fractal` makes it impossible to build on Darwin as it pulls in `gnome-desktop`.
