From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ng: disable broken "slow_write_pdf" tests
Date: Wed, 23 Feb 2022 11:08:46 +0000
Message-ID: <158118.r890925687@nixpkgs.nixlore.dev>
In-Reply-To: <158118@nixpkgs.nixlore.dev>
References: <158118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158118#pullrequestreview-890925687
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, one last change:
It's simpler and more robust to just add a `postCheck` instead of a comment. [Fixup](https://github.com/erikarvstedt/nixpkgs/commits/paperless-ng-disable-broken-tests-ea-3).
