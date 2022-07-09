From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.hardened: disable dhcpcd privsep
Date: Sat, 09 Jul 2022 11:11:40 +0000
Message-ID: <180747.c1179525660@nixpkgs.nixlore.dev>
In-Reply-To: <180747@nixpkgs.nixlore.dev>
References: <180747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180747#issuecomment-1179525660
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Once the correct solution is found

How will we remember this? Maybe create an issue and reference it in a TODO comment?

> refactor the NixOS test infrastructure

Awesome, but I have a large change pending for review, changing the Nix glue to use the module system. Might take another 2 weeks before the test infra maintainer can review that one. I'd be happy to help with some rebasing if need be.
You can find it here https://github.com/NixOS/nixpkgs/pull/177012. It doesn't really touch any code that's in NixOS modules or the python code.
