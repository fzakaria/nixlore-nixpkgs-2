From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] gnomeExtensions: normalize pnames
Date: Tue, 22 Jun 2021 08:19:53 +0000
Message-ID: <127499.c865704614@nixpkgs.nixlore.dev>
In-Reply-To: <127499@nixpkgs.nixlore.dev>
References: <127499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127499#issuecomment-865704614
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor This has just broken stable. The pull request you back-ported had a bug, see 571d540abf447f97b9b4db4a1e0665ec0a4dc06f. Please revert this ASAP.

In the future, please avoid back-porting changes with non-trivial refactorings. I know that it makes it harder to back-port the trivial package bumps, but it isn't worth the risk of breakage. Stable should deserve to be called "stable".
