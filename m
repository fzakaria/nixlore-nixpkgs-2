From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghcjs.stm: Fix evaluation error
Date: Wed, 22 Dec 2021 18:56:22 +0000
Message-ID: <151800.c999795206@nixpkgs.nixlore.dev>
In-Reply-To: <151800@nixpkgs.nixlore.dev>
References: <151800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151800#issuecomment-999795206
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to figure out an eval check for ghcjs at least, as we can't have builds (and by extension eval) via hydra…
