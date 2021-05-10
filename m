From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Mon, 10 May 2021 17:40:39 +0000
Message-ID: <121555.c837026677@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-837026677
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada 7c67820 is an implementation of `buildRebar3` on top of `rebar3 bare compile` (not extensively tested but seems to work!). I did it on top of #119452 to stop rebar3 from trying to load plugins (it seems that most of the plugins listed in `rebar.config`s in the wild aren't actually required to build, if you run into some that are required the `buildPlugins` argument should solve that)
