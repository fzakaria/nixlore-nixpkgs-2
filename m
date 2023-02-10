From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: reduce closure and suffix DRACUT_PATH
Date: Fri, 10 Feb 2023 18:37:26 +0000
Message-ID: <215378.c1426192789@nixpkgs.nixlore.dev>
In-Reply-To: <215378@nixpkgs.nixlore.dev>
References: <215378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215378#issuecomment-1426192789
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed again to substitute the `glibc` dependency with `stdenv.cc.libc` since that should always have `ldd` but should deal better with cross
