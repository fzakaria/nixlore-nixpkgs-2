From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Sat, 07 Oct 2023 15:52:41 +0000
Message-ID: <247766.c1751743678@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1751743678
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the test can be finished in a reasonable time (e.g. try `meson test --timeout-multiplier ?`), I prefer having a solution for #247024 instead of workaround each of them here (unless this happens on hydra.nixos.org), basically it will not likely be caused by this PR

Edit: But we can try this on ofborg...

@ofborg build libwacom
