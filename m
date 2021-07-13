From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebar3 not bulding on mac M1 due to failed checks
Date: Tue, 13 Jul 2021 07:21:19 +0000
Message-ID: <130012.c878843704@nixpkgs.nixlore.dev>
In-Reply-To: <130012@nixpkgs.nixlore.dev>
References: <130012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130012#issuecomment-878843704
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about disabling just the failing tests, it would probably by useful to tell if something more starts breaking? While Hydra apparently doesn't run that, we could at least tell if something more broke when installing the package.
If that is acceptable, I can send a PR in a moment. If not, then I can send one for disabling all the tests.

I could look into fixing that properly later, if I have some time, since I usually work on Linux it's not that pressing of an issue.
