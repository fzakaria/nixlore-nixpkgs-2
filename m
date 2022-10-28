From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 28 Oct 2022 21:33:01 +0000
Message-ID: <192548.c1295487218@nixpkgs.nixlore.dev>
In-Reply-To: <192548@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#issuecomment-1295487218
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dropped the extra aarch64 patch needed for Sage tests to pass. I don't think they need to block the update, since Sage tests were already broken on aarch64 before. The Sage fixes have been submitted upstream (https://trac.sagemath.org/ticket/34701) and are now part of #198355, which depends on the present PR. The GAP update itself should now be in a good state thanks to invaluable help from @fingolfin, so I'll put this up for review from the other maintainers.
