From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (unbreak) julia: use system blas only when not darwin
Date: Sun, 28 Mar 2021 21:53:53 +0000
Message-ID: <117874.c808965295@nixpkgs.nixlore.dev>
In-Reply-To: <117874@nixpkgs.nixlore.dev>
References: <117874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117874#issuecomment-808965295
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant rebuilding BLAS separately from the system version just inside Julia build.

The issue is that Apple ships BLAS — on the other platforms we do not depend on vendor toolchain in any similar way.
