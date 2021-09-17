From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Fri, 17 Sep 2021 21:32:14 +0000
Message-ID: <126411.c922093554@nixpkgs.nixlore.dev>
In-Reply-To: <126411@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#issuecomment-922093554
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah not sure. The way I have it currently, applications trying to use 10.12.2-only touch support will build successfully and registerTouch will do nothing. Alternatively we could mark the functions themselves as requiring 10.12.2 so that applications calling them fail to build. Probably doesn't make much of a difference, since either way touch apps won't work until the SDK bump.
