From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Thu, 06 Apr 2023 02:25:33 +0000
Message-ID: <218143.c1498403666@nixpkgs.nixlore.dev>
In-Reply-To: <218143@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1498403666
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a workaround for the test failure (verified pre-rebase), I want to merge this ASAP so that we can get as much people testing the GLib slice allocator fallout before branch-off as possible.

I would not block on the tracker issue, I do not think we support 32-bit platforms. if it is problematic for aarch64, we can disable the tests there, from the [patch](https://gitlab.gnome.org/GNOME/tracker/-/commit/d06090c19ad982467142df858c91ffd0bacfca29), it looks like it should not affect runtime.

Edit(bobby285271): There is some quick discussion in [#gnome:nixos.org](https://matrix.to/#/!XQQVyIbcAcHFvzmcTl:nixos.org/$Rg25FLFLaWeYYTloDXKq2bpmnGGTZE2i9MXfK4R7LCA?via=nixos.org&via=matrix.org&via=nixos.dev) for this.
