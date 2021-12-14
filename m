From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: apply CVE patches
Date: Tue, 14 Dec 2021 22:39:06 +0000
Message-ID: <150742.c994108422@nixpkgs.nixlore.dev>
In-Reply-To: <150742@nixpkgs.nixlore.dev>
References: <150742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150742#issuecomment-994108422
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't realize that the two darwin platforms are using such an old version (1.18.4). I don't feel like backporting these fixes, so I assume I'll change this PR to be linux-only (no `commonPatches`). There are probably more vulnerabilities in the old version already anyway, but certainly feel free to fix them (in a separate PR).

Since 2017! https://github.com/NixOS/nixpkgs/commit/10d48574eb7a501db9b6eab0f726db1c07c8e971
@NixOS/darwin-maintainers
