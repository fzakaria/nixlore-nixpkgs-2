From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome.ghex:_4.beta.1_=E2=86=92_42.0?=
Date: Fri, 08 Apr 2022 14:23:45 +0000
Message-ID: <167876.c1092917094@nixpkgs.nixlore.dev>
In-Reply-To: <167876@nixpkgs.nixlore.dev>
References: <167876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167876#issuecomment-1092917094
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin build failure is a regression since 4.alpha.1, maybe disable mmap-buffer-backend for darwin?

https://gitlab.gnome.org/GNOME/ghex/-/blob/42.0/meson.build#L122
https://stackoverflow.com/questions/3521303/is-there-really-no-mremap-in-darwin
