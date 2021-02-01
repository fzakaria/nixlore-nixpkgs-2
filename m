From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Mon, 01 Feb 2021 15:46:55 +0000
Message-ID: <107440.c770953178@nixpkgs.nixlore.dev>
In-Reply-To: <107440@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#issuecomment-770953178
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant that in general I would prefer a strategy to convert existing lock files (e.g. `mix.lock`) to Nix expressions, as in node2nix, mvn2nix, etc, rather than adding functions to fetch dependencies. Following along the other discussions though, it seems this is a bit of a nonstarter, at least until the `mix.lock` schema is solidified or some public API is exposed.

So is the idea here to call `fetchMixDeps` and then pass the result as `beamDeps` to `buildMix`? We'll want to add some documentation with an example.
