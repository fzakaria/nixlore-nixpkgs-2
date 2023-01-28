From: "prsteele" <prsteele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: mark some broken packages as not broken
Date: Sat, 28 Jan 2023 21:20:20 +0000
Message-ID: <211517.c1407490646@nixpkgs.nixlore.dev>
In-Reply-To: <211517@nixpkgs.nixlore.dev>
References: <211517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211517#issuecomment-1407490646
X-GitHub-Login: prsteele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout I've added `0.5.1` versions of each package to Hackage with relaxed bounds on `hspec`, and I'm able to build each of the packages against this commit. I manually patched `hackage-packages.nix`, and left that as a standalone commit unless it's better to just regenerate the whole file.
