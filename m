From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc 9.2
Date: Fri, 04 Jun 2021 23:40:17 +0000
Message-ID: <124999.c855124346@nixpkgs.nixlore.dev>
In-Reply-To: <124999@nixpkgs.nixlore.dev>
References: <124999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124999#issuecomment-855124346
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built GHC 9.2 on darwin and tested compilation of trivial binaries which seems to work. However when building any package it gets stuck on compiling `Setup.hs` (I don't know yet if it will ever finish, but it hasn't for over 15min as of writing this which is already bad). I'm not sure if this is some very specific performance regression which affects my (admittedly) very old Mac or if there is something else going on. Someone else testing would be appreciated.

~~The `ghc.withPackages` changes seem to work as expected, so I'm gonna cherry pick them onto `haskell-updates` as well.~~
