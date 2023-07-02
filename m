From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_webkitgtk:_2.40.2_=E2=86=92_2.40.3?=
Date: Sun, 02 Jul 2023 08:36:35 +0000
Message-ID: <240652.c1616454552@nixpkgs.nixlore.dev>
In-Reply-To: <240652@nixpkgs.nixlore.dev>
References: <240652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240652#issuecomment-1616454552
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the impression that building this always uses [lots of RAM](https://github.com/NixOS/nixpkgs/issues/195522) :joy: I personally suggest following a proper channel like nixos-unstable so the cache is guaranteed to be available on cache.nixos.org, or [try limiting `--cores`](https://github.com/NixOS/nixpkgs/pull/216808#issuecomment-1435522555) if you have to build yourself.
