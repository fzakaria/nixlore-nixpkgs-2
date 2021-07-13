From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebar3 not bulding on mac M1 due to failed checks
Date: Tue, 13 Jul 2021 20:57:18 +0000
Message-ID: <130012.c879397189@nixpkgs.nixlore.dev>
In-Reply-To: <130012@nixpkgs.nixlore.dev>
References: <130012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130012#issuecomment-879397189
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the fix is merged upstream – https://github.com/erlang/rebar3/commit/11055384dbd5bf7d181bca83a33b0e100275ff21. When I'm building rebar3 with this commit, it no longer leaks files into `/tmp`. Now we just have to wait for a release.

Not sure what to do about the PR in that regard, though. Depending on the release cadence it could be still useful to skip those tests in mean time, maybe?
