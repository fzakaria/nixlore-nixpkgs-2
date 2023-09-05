From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Tue, 05 Sep 2023 14:53:31 +0000
Message-ID: <247766.c1706776308@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1706776308
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, previously e4eb4e630558c483eb0009db2c3ee5c2c05fd125.

> Why was the Cairo downgrade needed?

Ping me if `nixosTests.gnome{,-xorg}` builds for you with newer cairo (previous attempts are documented in above comments), I do believe it is either a packaging issue or stupid mistake by me. There are no mass build changes in `1.17.6...1.17.8` so in theory bisect is not too painful if `system.replaceRuntimeDependencies` works here.
