From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `lib.trivial.orElse`, and tests for `lib.trivial.mapNullable`
Date: Thu, 20 Jul 2023 16:43:38 +0000
Message-ID: <244222.c1644252266@nixpkgs.nixlore.dev>
In-Reply-To: <244222@nixpkgs.nixlore.dev>
References: <244222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244222#issuecomment-1644252266
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds useful! I'm not 100% sure about the naming, `orElse` isn't bad, but here's some other ideas:
- `mapNullTo`: I like this one, would be even better if `mapNullable` would be named `mapNonNull` though
- `fromNullable`: [Matching Haskell](https://hackage.haskell.org/package/base-4.18.0.0/docs/Data-Maybe.html#v:fromMaybe)
- `ifNullThen`
