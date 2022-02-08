From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell-language-server: make linking configureable in wrapper
Date: Tue, 08 Feb 2022 20:30:40 +0000
Message-ID: <158669.c1033034113@nixpkgs.nixlore.dev>
In-Reply-To: <158669@nixpkgs.nixlore.dev>
References: <158669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158669#issuecomment-1033034113
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann I am sorry I haven‘t followed the platform specific and the linking problems to closely. It was my impression that hls did (except for ghc 9.2) build on aarch64.

Are there upsides for the other platforms as well from dynamic linking? I hadn‘t noticed any issues, even with template haskell.

I am honestly not sure that this wrapper is even worth it or the recommended install method any more when it has a 5 GB closure. That’s a huge downside. (Seriously, that feels like something we loose Haskell adoption to … Some people are really scared of big closures.)

Maybe we need to consider to changing the default here? Alternatively are there any downsides to enable dynamic linking in haskellPackages?
