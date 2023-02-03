From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Fri, 03 Feb 2023 19:00:56 +0000
Message-ID: <213896.c1416276376@nixpkgs.nixlore.dev>
In-Reply-To: <213896@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#issuecomment-1416276376
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot!

As described in https://nixos.org/manual/nixpkgs/stable/#maintaining-the-agda-package-set-on-nixpkgs, It's possible to check reverse dependencies of updated packages, or even the whole package set:

@ofborg build agda.passthru.tests.allPackages

> This pull request does not contain the required changes to automatically generated files for our Haskell package set, as I believe to be best practice in nixpkgs.

Does that mean that this PR should be targeted against `haskell-updates`?

CC @alexarice
