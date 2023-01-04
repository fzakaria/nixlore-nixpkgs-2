From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moto: Move tests into passthru.tests
Date: Wed, 04 Jan 2023 10:28:55 +0000
Message-ID: <208771.c1370747699@nixpkgs.nixlore.dev>
In-Reply-To: <208771@nixpkgs.nixlore.dev>
References: <208771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208771#issuecomment-1370747699
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably reduce the test scope; having the full scope is great but as you pointed out, it's just a lot.

Some day, with wheel building in a separate derivation, and CA derivations, this becomes less of an issue.
