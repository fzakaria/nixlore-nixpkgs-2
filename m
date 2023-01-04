From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: 3.24.35 -> 3.24.36
Date: Wed, 04 Jan 2023 06:18:32 +0000
Message-ID: <208973.c1370528199@nixpkgs.nixlore.dev>
In-Reply-To: <208973@nixpkgs.nixlore.dev>
References: <208973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208973#issuecomment-1370528199
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:bow: Please remove the patch for `gdk/wayland/cursor/meson.build` even it does apply (and also remove `fetchpatch2` from args). The whole `gdk/wayland/cursor` folder is removed in [this commit](https://gitlab.gnome.org/GNOME/gtk/-/commit/74bdb8d8a5ac64f224adea52aca3315653d51bb6).

(Yeah I imagine this will need to target staging, I rarely see mass rebuilds merged into master except critical security fixes, I am not using wayland and I don't know how bad the affect is, sorry for that)
