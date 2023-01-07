From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.35.0 -> 1.36.0
Date: Sat, 07 Jan 2023 12:59:06 +0000
Message-ID: <209106.c1374473268@nixpkgs.nixlore.dev>
In-Reply-To: <209106@nixpkgs.nixlore.dev>
References: <209106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209106#issuecomment-1374473268
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you verify `nix-build pkgs/stdenv/linux/make-bootstrap-tools.nix -A test` like the comment in the expression says?

Yes I did on x86_64 (store path: `/nix/store/xwj2dd9zc64ibmjzgk39aqy2payvhzsl-test-bootstrap-tools`)

> IMHO it's a bit much to inline the upstream changelog -- can't we link to it instead?

Well the release announcement is done on the busybox homepage which does not offer a way to link to a specific release so it is also not ideal. I have added the link in PR description.
