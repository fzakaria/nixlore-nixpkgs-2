From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `lib.trivial.orElse`, and tests for `lib.trivial.mapNullable`
Date: Thu, 20 Jul 2023 19:18:35 +0000
Message-ID: <244222.c1644467380@nixpkgs.nixlore.dev>
In-Reply-To: <244222@nixpkgs.nixlore.dev>
References: <244222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244222#issuecomment-1644467380
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hehe I see! Hmm so the `orElse` from Haskell has the opposite argument ordering than the `orElse` here, but I don't think using `fromNullable` is that great, it's not obvious what it does.

My favorite then is `mapNullTo`, I'll also ask @roberth for an opinion on this.
