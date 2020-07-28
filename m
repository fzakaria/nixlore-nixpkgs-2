From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangMultiStdenv is unable to link i686 code
Date: Tue, 28 Jul 2020 06:16:04 +0000
Message-ID: <94023.c664800292@nixpkgs.nixlore.dev>
In-Reply-To: <94023@nixpkgs.nixlore.dev>
References: <94023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94023#issuecomment-664800292
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unfortunately not that easy for my use case, I am trying to package something that specifically requires Clang capable of linking both 64-bit and 32-bit code.

I rebased my derivation on a checkout of 1f03d4980f163bc485960c793159d90afe4ea62b (last known-good commit for this test) and the build indeed progresses past the first 32-bit linking. I'll try to figure out the exact commit that broke this when I have abit more time at hand.
