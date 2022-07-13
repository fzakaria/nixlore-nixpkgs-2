From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hadoop: fix failing evaluation on platforms other than x86_64-linux
Date: Wed, 13 Jul 2022 21:33:15 +0000
Message-ID: <181360.c1183699953@nixpkgs.nixlore.dev>
In-Reply-To: <181360@nixpkgs.nixlore.dev>
References: <181360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181360#issuecomment-1183699953
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to fix eval for me: `nix-env --option system aarch64-linux -f default.nix -qaP --xml --out-path --show-trace --meta` now appears to give xml output again.

Not sure why ofborg is failing though...

Edit: seems like the ofborg fail was a fluke.
