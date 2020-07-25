From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: build with standard libevent
Date: Sat, 25 Jul 2020 22:32:31 +0000
Message-ID: <93854.c663912689@nixpkgs.nixlore.dev>
In-Reply-To: <93854@nixpkgs.nixlore.dev>
References: <93854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93854#issuecomment-663912689
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context: This was originally added in commit e3d262e0d4abe85e3e165641ab258f447a0dbe78 but is not needed anymore, because the top-level openssl is now at 1.1.x, so Tor and libevent share the same openssl version. I confirmed with `nix-store -q --tree $(nix-build -A tor)` that only one openssl version is included in the closure.
