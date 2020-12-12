From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gauche:_0.9.9_=E2=86=92_0.9.10?=
Date: Sat, 12 Dec 2020 04:36:02 +0000
Message-ID: <106679.c743701314@nixpkgs.nixlore.dev>
In-Reply-To: <106679@nixpkgs.nixlore.dev>
References: <106679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106679#issuecomment-743701314
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we need to use another gauche for bootstrap. How about to copy old `default.nix` to another file, say `boot.nix`, and add `(callPackage ./boot.nix {})` to `nativeBuildInputs`?
