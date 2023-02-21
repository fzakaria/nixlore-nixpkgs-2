From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 7zz: cross-compile for mingw
Date: Tue, 21 Feb 2023 12:43:22 +0000
Message-ID: <217472.c1438417918@nixpkgs.nixlore.dev>
In-Reply-To: <217472@nixpkgs.nixlore.dev>
References: <217472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217472#issuecomment-1438417918
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully compiled `nix-build -A pkgsCross.mingwW64._7zz` and `pkgsCross.mingw32._7zz`.

I tried running the resulting `result/bin/7zz.exe`, with wine/wine64, but they complained about `mcfgthread-12.dll`. I'd assume that library is available on a real windows, so I didn't test any further :-D
