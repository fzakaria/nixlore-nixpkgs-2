From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: refactor writeTextFile to be overridable, fixes #126344
Date: Mon, 14 Jun 2021 15:50:13 +0000
Message-ID: <126758.r683070056@nixpkgs.nixlore.dev>
In-Reply-To: <126758@nixpkgs.nixlore.dev>
References: <126758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126758#pullrequestreview-683070056
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

My main complaint is that the three changes are not really split up into multiple commits:

* Adding support for overriding the checkPhase
* Adding support for disabling tests in `pkgs/tests/writers.nix`
* Adding tests for `writeShellScript` overriding

I think it'd be probably easier to add a new test under `pkgs/test` instead of shoehorning it into the `writers` tests since `writeShellScript` isn't even a `writer`. Apologies, I mixed that up before for some reason.
