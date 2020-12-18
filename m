From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server: nuked references to GHC causes hlint plugin to fail
Date: Fri, 18 Dec 2020 19:39:02 +0000
Message-ID: <107098.c748283489@nixpkgs.nixlore.dev>
In-Reply-To: <107098@nixpkgs.nixlore.dev>
References: <107098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107098#issuecomment-748283489
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual describes in section https://haskell4nix.readthedocs.io/nixpkgs-users-guide.html#how-to-install-a-compiler-with-libraries how to set the environment variables `NIX_GHC_LIBDIR` et al. I assume that you have *not* set that environment variable for your shell environment? If that is so, could you please set the variable (and the others) and try again? I'm pretty sure that configuring the path to your `ghc` installation in the environment would fix the issues you're seeing.
