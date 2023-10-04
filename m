From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/bit-representation: init
Date: Wed, 04 Oct 2023 18:18:35 +0000
Message-ID: <258834.r1658231959@nixpkgs.nixlore.dev>
In-Reply-To: <258834@nixpkgs.nixlore.dev>
References: <258834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258834#pullrequestreview-1658231959
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

These char -> int attribute sets should not be exposed in the interface, it's an implementation detail.

There's also already `lib.toHexString` and `lib.toBaseDigits` which this PR should unify with.

I also think it should be called `lib.intRepresentations` or so, "bit" would only match for binary.
