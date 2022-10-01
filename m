From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 78 fonts: Fix build after #173430 changed postFetch semantics
Date: Sat, 01 Oct 2022 08:09:59 +0000
Message-ID: <193478.r1127500477@nixpkgs.nixlore.dev>
In-Reply-To: <193478@nixpkgs.nixlore.dev>
References: <193478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193478#pullrequestreview-1127500477
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're willing to do it could you please fix them correctly like one of the fixes in https://github.com/NixOS/nixpkgs/pull/175381

if there's something you don't know how to fix like that then leave it like it is currently(with overrideAttrs) and i'll fix it

here's a tip which can be make it easier
`git diff --name-only @ @~ | xargs vim -p` will open all the files in the latest commit in vim
