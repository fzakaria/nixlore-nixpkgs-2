From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zstd:_1.5.4_=E2=86=92_1.5.5?=
Date: Wed, 05 Apr 2023 01:14:07 +0000
Message-ID: <224738.c1496792827@nixpkgs.nixlore.dev>
In-Reply-To: <224738@nixpkgs.nixlore.dev>
References: <224738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224738#issuecomment-1496792827
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be plain ascii to play nicely with tooling.

Which tooling?

`maintainers/scripts/update.nix` uses unicode:

https://github.com/NixOS/nixpkgs/blob/7884a01ebfed4b4ee8abc39113d1417665b9b05a/maintainers/scripts/update.py#L103
