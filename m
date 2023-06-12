From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] haskellPackages: update stackage and hackage
Date: Mon, 12 Jun 2023 08:48:44 +0000
Message-ID: <236431.c1586874562@nixpkgs.nixlore.dev>
In-Reply-To: <236431@nixpkgs.nixlore.dev>
References: <236431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236431#issuecomment-1586874562
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  [[iphonex]](https://hydra.nixos.org/build/223623028) [[penguinx]](https://hydra.nixos.org/build/223622863) [haskellPackages.monad-bayes](https://hydra.nixos.org/eval/1796290?filter=haskellPackages.monad-bayes) 

The tests for `monad-bayes` are flaky (cause yet unknown, see https://github.com/tweag/monad-bayes/issues/275, https://github.com/tweag/monad-bayes/issues/283). We could either run CI a few more times here and hope that it will eventually cache a test success, or we could temporarily add `dontCheck` until the upstream issues are resolved. What's better?
