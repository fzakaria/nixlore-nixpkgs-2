From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda nixos test: fix hello world program
Date: Sun, 28 Mar 2021 19:52:51 +0000
Message-ID: <116677.c808949986@nixpkgs.nixlore.dev>
In-Reply-To: <116677@nixpkgs.nixlore.dev>
References: <116677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116677#issuecomment-808949986
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The LLVM problem is older and known: #111738

Then @alexarice please mark this package as broken for aarch64, and add to `passthru.tests` this test. `privacyidea` is a good example of a package which has a nixos module, a nixos test and it's nixos test is defined in the package.
