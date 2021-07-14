From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.postcss-cli: fix execution of binary
Date: Wed, 14 Jul 2021 12:59:45 +0000
Message-ID: <130027.c879869896@nixpkgs.nixlore.dev>
In-Reply-To: <130027@nixpkgs.nixlore.dev>
References: <130027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130027#issuecomment-879869896
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could definitely add the `passthru.tests` attribute in the overrides file.
I'm never hard to please when someone wants to write a test and you're the first one to do it for a node package, so more power to you.
If I were doing it, I'd use `callPackage` and put the file at a path like `pkgs/development/node-packages/package-tests/postcss-cli.nix`.
I've written this kind of test inline before, but only when it was one package per file.
