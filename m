From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.packages: move platform specific overrides into own configuration files
Date: Sat, 08 May 2021 17:57:02 +0000
Message-ID: <122186.c835449095@nixpkgs.nixlore.dev>
In-Reply-To: <122186@nixpkgs.nixlore.dev>
References: <122186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122186#issuecomment-835449095
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May be best to split the hash-changing changes into a separate PR? That way you can use ofborg results.

With the way the darwin  overrides were done I don't think it's entirely possible and it'd be a nasty rebase nevertheless. Not sure how aarch64 fits into the picture for ofborg, I've picked some of the commits onto the haskell-updates branch now.
