From: "titanous" <titanous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temporal: enable tests
Date: Wed, 06 Apr 2022 01:51:01 +0000
Message-ID: <167455.c1089646962@nixpkgs.nixlore.dev>
In-Reply-To: <167455@nixpkgs.nixlore.dev>
References: <167455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167455#issuecomment-1089646962
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Realize the solution I'm offering here is working now. We are going from 0 tests to lots of tests.

Tests aren't useful if they break with every new release, which is what will happen with this approach. In order for this to be maintainable, the constraints need to be enforced upstream, by creating a limited test set run with `-short` that is checked in their CI.
