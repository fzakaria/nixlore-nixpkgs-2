From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: fix c++ headers when same triplet cross compiling
Date: Wed, 12 Jul 2023 22:51:08 +0000
Message-ID: <240435.c1633305819@nixpkgs.nixlore.dev>
In-Reply-To: <240435@nixpkgs.nixlore.dev>
References: <240435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240435#issuecomment-1633305819
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Both `nix-build -A pkgsCross.gnu64-with-xcode.bash`

We need test cases that work for people without darwin systems.

> and `nix-build -A pkgsCross.gnu64.bash` fail with:

That failure is due to #40797 which is fixed by #238154.
