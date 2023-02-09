From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation.nix: Support `inputDerivation` on `disallowedReferences`
Date: Thu, 09 Feb 2023 19:41:42 +0000
Message-ID: <215168.c1424717081@nixpkgs.nixlore.dev>
In-Reply-To: <215168@nixpkgs.nixlore.dev>
References: <215168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215168#issuecomment-1424717081
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually not sure what use cases `inputDerivation` has now that [`mkShell` is buildable](https://github.com/NixOS/nixpkgs/pull/153194). They are using essentially the same approach though, it would be good to keep them in sync somehow
