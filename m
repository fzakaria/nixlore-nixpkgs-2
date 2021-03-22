From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-valgrind: upgrade to 2.0.0; shellhub-agent: upgrade to 0.6.0
Date: Mon, 22 Mar 2021 23:27:20 +0000
Message-ID: <117249.c804461666@nixpkgs.nixlore.dev>
In-Reply-To: <117249@nixpkgs.nixlore.dev>
References: <117249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117249#issuecomment-804461666
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The test failure might be fixable by patching the vendored `assert_cmd` sources. https://docs.rs/assert_cmd/1.0.3/src/assert_cmd/cargo.rs.html#198-200

Not really; I checked with `nix-shell` and it needs to have the `valgrind` as input. I just don't know how to add it to the tests phase.
