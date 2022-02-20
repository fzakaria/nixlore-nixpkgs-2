From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ng: disable broken "slow_write_pdf" tests
Date: Sun, 20 Feb 2022 13:59:24 +0000
Message-ID: <158118.r888039926@nixpkgs.nixlore.dev>
In-Reply-To: <158118@nixpkgs.nixlore.dev>
References: <158118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158118#pullrequestreview-888039926
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

[Fixup](https://github.com/erikarvstedt/nixpkgs/commits/paperless-ng-disable-broken-tests-ea).
(Fetch with `git fetch https://github.com/erikarvstedt/nixpkgs paperless-ng-disable-broken-tests-ea`.)
This makes it clear that the check phase is run after the install phase and that the PWD change (`cd src`) in `preCheck` has no effect on the install phase.
