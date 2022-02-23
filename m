From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ng: disable broken "slow_write_pdf" tests
Date: Wed, 23 Feb 2022 10:56:36 +0000
Message-ID: <158118.r890912402@nixpkgs.nixlore.dev>
In-Reply-To: <158118@nixpkgs.nixlore.dev>
References: <158118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158118#pullrequestreview-890912402
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@jojosch, thanks!
The comment `working directory changed to ./src for the duration of the checkPhase` is incorrect because PWD is not reset after `pytestCheckPhase`. 
I'd change the comment [like this](https://github.com/erikarvstedt/nixpkgs/commits/paperless-ng-disable-broken-tests-ea-2).
