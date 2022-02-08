From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell-language-server: make linking configureable in wrapper
Date: Tue, 08 Feb 2022 20:55:22 +0000
Message-ID: <158669.c1033053056@nixpkgs.nixlore.dev>
In-Reply-To: <158669@nixpkgs.nixlore.dev>
References: <158669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158669#issuecomment-1033053056
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there upsides for the other platforms as well from dynamic linking? I hadn‘t noticed any issues, even with template haskell.

I think this is relevant if you use e. g. TH and system libraries, as without dynamic linking the (partially buggy, especially on darwin) GHC internal linker is used instead of the system one.
