From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.postcss-cli: fix execution of binary
Date: Wed, 14 Jul 2021 12:29:31 +0000
Message-ID: <130027.c879849456@nixpkgs.nixlore.dev>
In-Reply-To: <130027@nixpkgs.nixlore.dev>
References: <130027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130027#issuecomment-879849456
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual [has a section](https://nixos.org/manual/nixpkgs/stable/#ssec-package-tests-writing). It's somewhat of a new thing to write this kind of test.

Tests in `checkPhase` are more prevalent, but those don't run in a clean environment, which I think is quite important because of the presence of node modules in the build environment, which is not realistic.
