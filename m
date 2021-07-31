From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmp: fix cross compilation to windows
Date: Sat, 31 Jul 2021 09:04:53 +0000
Message-ID: <132188.c890315991@nixpkgs.nixlore.dev>
In-Reply-To: <132188@nixpkgs.nixlore.dev>
References: <132188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132188#issuecomment-890315991
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into the same issue when trying to build `pkgsCross.mingw32.hello` on master. Same fix. Maybe this should go somewhere more general?
This seems to be a somewhat recent issue, I do not run into it on `nixpkgs-20.09`.
cc @Ericson2314
