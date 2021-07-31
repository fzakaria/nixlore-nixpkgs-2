From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmp: fix cross compilation to windows
Date: Sat, 31 Jul 2021 10:47:52 +0000
Message-ID: <132188.c890328931@nixpkgs.nixlore.dev>
In-Reply-To: <132188@nixpkgs.nixlore.dev>
References: <132188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132188#issuecomment-890328931
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This one also needs to target staging, due to the number of rebuilds.

Actually, I'm confused.
I see @NixOS/ofborg tagged this as linux/darwin rebuilds, but I'd expect `lib.optionalString stdenv.targetPlatform.isWindows` to prevent those from being affected? And AFAICT the mingw build was broken, so maybe no actual rebuild is triggered?
