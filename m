From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect failing to build with clang 16
Date: Fri, 06 Oct 2023 12:03:58 +0000
Message-ID: <259156.c1750525930@nixpkgs.nixlore.dev>
In-Reply-To: <259156@nixpkgs.nixlore.dev>
References: <259156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259156#issuecomment-1750525930
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dropping down to v13 makes the `libredirect` work again. (SIP still disabled) Tested with [viraptor@cb6a824](https://github.com/viraptor/nixpkgs/commit/cb6a824248a5357542c7f78c5bfcae938316cbd4)

That would suggest it is indeed a regression. 😞

I’m building it with both clang 13 and clang 16, so I can compare the generated binaries for differences.
