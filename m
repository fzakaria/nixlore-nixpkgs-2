From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cabal-paths patch for ghc 9.2.x
Date: Tue, 03 Jan 2023 23:40:14 +0000
Message-ID: <184041.c1370333590@nixpkgs.nixlore.dev>
In-Reply-To: <184041@nixpkgs.nixlore.dev>
References: <184041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184041#issuecomment-1370333590
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you rebase on `master`? I think the `regex-rure` hack can be dropped now. The patch will need to be applied to 9.2.4 and 9.2.5 now.

Porting that stuff to 9.4.* can be done in a separate step then.
