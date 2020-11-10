From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failure of LLVM build from source (missing zlib module)
Date: Tue, 10 Nov 2020 08:42:20 +0000
Message-ID: <102195.c724553220@nixpkgs.nixlore.dev>
In-Reply-To: <102195@nixpkgs.nixlore.dev>
References: <102195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102195#issuecomment-724553220
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more observation: Package search in NixOs reveals over 3000 results. Are those modules? The Python website does list zlib as a separate module. It could be in one of the 3000 packages, but there is no obvious match for zlib.

https://docs.python.org/3.8/library/zlib.html
https://search.nixos.org/packages?channel=20.09&from=0&size=30&sort=alpha_asc&query=python38
https://search.nixos.org/packages?channel=20.09&from=0&size=30&sort=alpha_asc&query=zlib
