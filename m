From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.9.14_=E2=86=92_2.10.0?=
Date: Mon, 22 Aug 2022 22:07:50 +0000
Message-ID: <187204.c1223196088@nixpkgs.nixlore.dev>
In-Reply-To: <187204@nixpkgs.nixlore.dev>
References: <187204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187204#issuecomment-1223196088
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We applied the lxml workaround for stable in #182708, but it may be worth applying https://gitlab.gnome.org/GNOME/libxml2/-/commit/5930fe01963136ab92125feec0c6204d9c9225dc too in case any other apps are using a similar pattern.
