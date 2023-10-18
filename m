From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Wed, 18 Oct 2023 12:46:03 +0000
Message-ID: <247766.c1768378162@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1768378162
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've hit some transient test failures while rebuilding my system in `libsecret`, but I cannot seem to reproduce them otherwise (a night of building libsecret in a loop didn't have a single failure). Might be load related, cause the two times it happened was while building webkitgtk specifically.
