From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: stop static binaries referencing libs
Date: Thu, 24 Mar 2022 03:56:11 +0000
Message-ID: <156510.c1077042041@nixpkgs.nixlore.dev>
In-Reply-To: <156510@nixpkgs.nixlore.dev>
References: <156510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156510#issuecomment-1077042041
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll work on making my change into a proper PR, and hopefully have something ready later on today. I don't have an x86_64-darwin to test on, but I'm guessing the problem is the same on both.

There's also the perl problem on x86_64-linux (https://github.com/NixOS/nixpkgs/pull/156510#issuecomment-1059039638), which will be unrelated to the darwin fixes. If there's time pressure, we should revert until all the fixes are ready.
