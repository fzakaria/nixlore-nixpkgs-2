From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vte: fix cross
Date: Fri, 29 Jul 2022 22:38:19 +0000
Message-ID: <183278.c1200002663@nixpkgs.nixlore.dev>
In-Reply-To: <183278@nixpkgs.nixlore.dev>
References: <183278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183278#issuecomment-1200002663
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right, vte is C++.

So all dependents also need to use the same compiler version, which then has knock-on effects for their other depnedencies.  Ugh.  (But just switching out GCC for Clang has the same problem.)
