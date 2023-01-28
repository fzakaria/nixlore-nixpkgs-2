From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: mark some broken packages as not broken
Date: Sat, 28 Jan 2023 06:47:11 +0000
Message-ID: <211517.c1407311712@nixpkgs.nixlore.dev>
In-Reply-To: <211517@nixpkgs.nixlore.dev>
References: <211517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211517#issuecomment-1407311712
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prsteele I just updated the hackage pin on `haskell-updates` and opened https://github.com/NixOS/nixpkgs/pull/213089.

I tried compiling `glpk-headers`, but I got an error about the required version for the `hspec` dependency.  Could you take a look at that?  (I didn't check the other packages you've unbroken in this PR)
