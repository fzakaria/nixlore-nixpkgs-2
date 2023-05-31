From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.iproute 1.7.12 fails to pass the tests
Date: Wed, 31 May 2023 18:44:00 +0000
Message-ID: <231216.c1570735612@nixpkgs.nixlore.dev>
In-Reply-To: <231216@nixpkgs.nixlore.dev>
References: <231216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231216#issuecomment-1570735612
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A better fix than my revert has been merged into the linux releases, see https://github.com/hercules-ci/hercules-ci-agent/issues/514 for context.
You shouldn't need the  ghcworkaround on current versions of NixOS. I can't speak for other distros.
