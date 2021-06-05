From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc 9.2
Date: Sat, 05 Jun 2021 00:21:05 +0000
Message-ID: <124999.c855152773@nixpkgs.nixlore.dev>
In-Reply-To: <124999@nixpkgs.nixlore.dev>
References: <124999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124999#issuecomment-855152773
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskell.packages.ghc8102Binary.ghc.withPackages` does not work.

* It seems to have extra symlinks to `libiconv.dylib` on darwin which break the build
* Even if I fixed that problem, it didn't find any bundled packages or at least couldn't import them.

(Only tested on darwin so far).
