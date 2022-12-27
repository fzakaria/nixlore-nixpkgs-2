From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: use ffi/expat as system libraries
Date: Tue, 27 Dec 2022 13:01:50 +0000
Message-ID: <206642.c1365884992@nixpkgs.nixlore.dev>
In-Reply-To: <206642@nixpkgs.nixlore.dev>
References: <206642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206642#issuecomment-1365884992
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know why the own copies are used for cygwin and aarch64?

I think it was the opposite, on `cygwin` and `aarch64` we use the system libraries, while in the other platforms we use the included libraries. This PR changes it to use the system libraries for all platforms.

BTW, we already do the same for Python 3: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/cpython/default.nix#L308-L309
