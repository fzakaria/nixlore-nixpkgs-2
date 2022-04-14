From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jl: build failure due to ghc 9
Date: Thu, 14 Apr 2022 19:37:02 +0000
Message-ID: <168256.c1099559377@nixpkgs.nixlore.dev>
In-Reply-To: <168256@nixpkgs.nixlore.dev>
References: <168256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168256#issuecomment-1099559377
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware of this failure, but fixing it will require a bit of patching. Upstream didn't update the package to ghc 9 yet. Right now I don't have much time to do that, so in the meantime you could install it from stable, where it does build.

Please change the title to something like "jl: build failure due to ghc 9"
