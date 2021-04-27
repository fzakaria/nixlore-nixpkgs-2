From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sanic: 21.3.2 -> 21.3.4; fix tests
Date: Tue, 27 Apr 2021 17:03:55 +0000
Message-ID: <120881.c827765698@nixpkgs.nixlore.dev>
In-Reply-To: <120881@nixpkgs.nixlore.dev>
References: <120881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120881#issuecomment-827765698
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sanic-testing` needed to be moved to `propagatedBuildInputs`. On the bright side, we can disable tests only when the new packages are used as dependencies of `sanic`.
