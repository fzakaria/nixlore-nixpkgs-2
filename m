From: "avieth" <avieth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.graphql: remove asserts
Date: Wed, 30 Mar 2022 16:12:44 +0000
Message-ID: <166425.c1083340289@nixpkgs.nixlore.dev>
In-Reply-To: <166425@nixpkgs.nixlore.dev>
References: <166425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166425#issuecomment-1083340289
X-GitHub-Login: avieth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are you hitting these asserts? 

I apply an overlay which picks a new hspec, and then check every member of the package set, causing the assertion to fail and the program to crash.

> The intention behind them is that when they fire, they ought to be cleaned up altogether as the fix guarded by them is no longer necessary.

Not sure I follow this. Do you mean I ought to override graphql too? Wouldn't be such a nice workaround IMO since graphql is not even used in my application. I don't need to build it.
