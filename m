From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libkeyfinder: 2.1 -> 2.2.4
Date: Wed, 03 Feb 2021 08:38:53 +0000
Message-ID: <111633.c772334909@nixpkgs.nixlore.dev>
In-Reply-To: <111633@nixpkgs.nixlore.dev>
References: <111633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111633#issuecomment-772334909
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, I didn't dig deeper than that, but given that upstream runs the `install` step before running tests, we _probably_ (note: just guessing) may want to use `installCheckPhase` instead.

I don't think that's the problem: The tests are built as part of the `buildPhase` in this case.
