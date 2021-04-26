From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Mon, 26 Apr 2021 13:31:56 +0000
Message-ID: <117081.c826838263@nixpkgs.nixlore.dev>
In-Reply-To: <117081@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-826838263
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me and @ maxeaubrey have been running it on our production systems without a hitch for a while now so I would consider this ready to merge. Of course more testing is always welcome.

There are still some [failing builds](https://hydra.nixos.org/eval/1665478#tabs-still-fail), a few due to the new GLib but those are mostly leaf packages so I would not bother much with them.
