From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.21.2 -> 3.22.1
Date: Mon, 13 Dec 2021 08:18:43 +0000
Message-ID: <147818.c992214512@nixpkgs.nixlore.dev>
In-Reply-To: <147818@nixpkgs.nixlore.dev>
References: <147818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147818#issuecomment-992214512
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll keep building on the M1, but I suspect it will build correctly, and even if it doesn't I wouldn't want to block merging this for it.
The bigger issue the `x86_64-darwin` build of `llvm_11` timing out on ofborg, hopefully once it's merged it's going to build fine in hydra and then ofborg builds can get it from the cache.

@NixOS/darwin-maintainers does anyone know more about this?
