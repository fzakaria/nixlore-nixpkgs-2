From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.mod_perl2: fix build on perl-5.34.0, add nixos test
Date: Sat, 14 Aug 2021 13:47:12 +0000
Message-ID: <133768.c898896691@nixpkgs.nixlore.dev>
In-Reply-To: <133768@nixpkgs.nixlore.dev>
References: <133768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133768#issuecomment-898896691
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest adding `nixosTests.mod_perl` to `passthru.tests` for `perl.pkgs.mod_perl2` and `apacheHttpdPackages.mod_perl`, so the test will be executed by @ofborg CI automatically when someone touches mod_perl2 directly (also should increase discoverability since nixos tests are often overlooked).
