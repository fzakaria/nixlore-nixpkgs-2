From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc{901,921,HEAD}: fix aarch64-darwin build
Date: Tue, 09 Nov 2021 11:22:28 +0000
Message-ID: <145128.c964057720@nixpkgs.nixlore.dev>
In-Reply-To: <145128@nixpkgs.nixlore.dev>
References: <145128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145128#issuecomment-964057720
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak You'll have to try, but it *should* work. Reason 9.0.1 was picked was that it was the only GHC version fulfilling the “at most two major releases older” requirement for bootstrapping at the time (9.2.1 came later).
