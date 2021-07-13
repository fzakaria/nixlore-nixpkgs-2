From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebar3 not bulding on mac M1 due to failed checks
Date: Tue, 13 Jul 2021 07:48:57 +0000
Message-ID: <130012.c878860037@nixpkgs.nixlore.dev>
In-Reply-To: <130012@nixpkgs.nixlore.dev>
References: <130012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130012#issuecomment-878860037
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada – here's the PR: https://github.com/NixOS/nixpkgs/pull/130074. I have ran the build a couple of times already and no other tests failed, so at the very least they are not _that_ flaky.

@DianaOlympos – if that's not much of an effort, then I can try (at least rebar3 readme doesn't make it sound like a big deal). I assume this means I would have to install Erlang via some other means than Nix (homebrew, asdf), right?
