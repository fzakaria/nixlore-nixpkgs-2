From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_elmerfem:_9.0_=E2=86=92_unstable-2022-08-30?=
Date: Thu, 01 Sep 2022 19:17:39 +0000
Message-ID: <189014.c1234684552@nixpkgs.nixlore.dev>
In-Reply-To: <189014@nixpkgs.nixlore.dev>
References: <189014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189014#issuecomment-1234684552
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added `mainProgram`. Feel free to pull and squash it (if you can). With this, `nix run .#elmerfem` will work. (for people using flakes at least)
Also reorder attributes per phases order (unpack => patch => configure => build => test => install)

cmakeFlags (is configure phase) and it's indentation is off.
