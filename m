From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: 0.4.5 -> 0.5.1
Date: Tue, 03 Aug 2021 22:34:31 +0000
Message-ID: <132604.r721699752@nixpkgs.nixlore.dev>
In-Reply-To: <132604@nixpkgs.nixlore.dev>
References: <132604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132604#pullrequestreview-721699752
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code-wise LGTM.

However it is important to remember that `nixpkgs` is still packaging GraalVM [21.0.0](https://github.com/NixOS/nixpkgs/blob/3e712c9a24e7ba3e88539d530a809077741b6ead/pkgs/development/compilers/graalvm/community-edition.nix#L40) while [Babashka itself expects GraalVM 21.1](https://github.com/babashka/babashka/commit/35103f40ef113c5528dd74e3a547a6020ecf449f).

There is even a known bug with [Babashka compiled with GraalVM 21.0](https://github.com/babashka/babashka/issues/884).

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
