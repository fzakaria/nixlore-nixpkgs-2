From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHC loadArchive clang++ error on macOS
Date: Wed, 09 Feb 2022 04:04:30 +0000
Message-ID: <149942.c1033322158@nixpkgs.nixlore.dev>
In-Reply-To: <149942@nixpkgs.nixlore.dev>
References: <149942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149942#issuecomment-1033322158
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this a bit more again tonight and I still don't really know what the best path forwards is here.

Some related issues:
- https://github.com/tweag/rules_haskell/issues/1601#issuecomment-938450658
- https://github.com/NixOS/nixpkgs/issues/42059
- https://gitlab.haskell.org/ghc/ghc/-/issues/16590

---

@jwiegley I saw that you opened the GHC issue linked above; did you ever find a satisfactory workaround to the issue (or was it resolved for you in an updated GHC release)?
