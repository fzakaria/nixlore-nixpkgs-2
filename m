From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cherrytree: 0.39.4 -> 0.99.37
Date: Fri, 11 Jun 2021 05:35:16 +0000
Message-ID: <126490.c859280992@nixpkgs.nixlore.dev>
In-Reply-To: <126490@nixpkgs.nixlore.dev>
References: <126490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126490#issuecomment-859280992
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As-is I don't think I can backport it. I tried building on Darwin and it failed: gtksourceviewmm and gspell are marked Linux-only, gspell doesn't compile if I enable it and that blocks cherrytree from getting past the cmake phase. For Darwin users this would be a bump that removes this package.

Edit: gspell may be fixable with https://github.com/mjlbach/nixpkgs/commit/5cf11fc91af7effed5cb2ccb3d4cb9ffa0e100b3. I'll give it another shot after work.
