From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: move NIX_CFLAGS_COMPILE to the env attrset
Date: Thu, 23 Feb 2023 16:46:25 +0000
Message-ID: <217206.c1442098805@nixpkgs.nixlore.dev>
In-Reply-To: <217206@nixpkgs.nixlore.dev>
References: <217206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217206#issuecomment-1442098805
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rPackages emscriptenPackages fixes https://github.com/NixOS/nixpkgs/pull/217870

appears to be a problem in only those sets

checked with `git diff --name-only @ @~6 | xargs rg overrideDerivation` on this branch
