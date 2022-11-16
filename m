From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python310Packages.sip:_6.7.1_=E2=86=92_6.7.4?=
Date: Wed, 16 Nov 2022 10:18:10 +0000
Message-ID: <201400.c1316747018@nixpkgs.nixlore.dev>
In-Reply-To: <201400@nixpkgs.nixlore.dev>
References: <201400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201400#issuecomment-1316747018
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite some packages depend on this one: https://gist.github.com/GrahamcOfBorg/73e5d62a446e50cf5fb98612abbd5934

Is there a good way to test the effect of this bump on them? My laptop doesn't have sufficient free space for running `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` for this PR.
