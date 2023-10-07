From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/bit-representation: init
Date: Sat, 07 Oct 2023 13:38:30 +0000
Message-ID: <258834.c1751715501@nixpkgs.nixlore.dev>
In-Reply-To: <258834@nixpkgs.nixlore.dev>
References: <258834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258834#issuecomment-1751715501
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These char -> int attribute sets should not be exposed in the interface, it's an implementation detail.
> 
> There's also already `lib.toHexString` and `lib.toBaseDigits` which this PR should unify with.
> 
> I also think it should be called `lib.intRepresentations` or so, "bit" would only match for binary.

Whoa, I didn't know about `toBaseDigits`. It's almost the same thing I am trying to do here lol.
