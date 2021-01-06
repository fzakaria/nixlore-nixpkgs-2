From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sympy: 1.6.2 -> 1.7.1
Date: Wed, 06 Jan 2021 17:09:47 +0000
Message-ID: <107663.c755433414@nixpkgs.nixlore.dev>
In-Reply-To: <107663@nixpkgs.nixlore.dev>
References: <107663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107663#issuecomment-755433414
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that the `singular.pyx` Sage segfault is intermittent

In that case I think it would be best to disable that test. Otherwise users will have to run the whole testsuite locally whenever the test fails on hydra.

That is unrelated to this PR though. Thanks for the reviews @collares and @omasanori!
