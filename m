From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: create binary wrappers
Date: Wed, 09 Sep 2020 10:31:02 +0000
Message-ID: <95569.c689474883@nixpkgs.nixlore.dev>
In-Reply-To: <95569@nixpkgs.nixlore.dev>
References: <95569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95569#issuecomment-689474883
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you give some insight in why you chose `nim` over, like C/C++/rust/go for this rather base feature?
As far as I know we don’t have any nim code in any stdenv-related building blocks so far, so this adds another bootstrapping requirement to nixpkgs.
