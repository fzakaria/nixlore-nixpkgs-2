From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules/bundler-env: Replace makeWrapper with makeBinaryWrapper to make bundled ruby apps work on macOS
Date: Tue, 08 Mar 2022 17:08:50 +0000
Message-ID: <161298.c1062006132@nixpkgs.nixlore.dev>
In-Reply-To: <161298@nixpkgs.nixlore.dev>
References: <161298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161298#issuecomment-1062006132
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In general, we can merge such changes to a staging branch and use hydra builds to test that everything is functional. That might be a good idea when we'll want to make Python's wrappers binary, here perhaps it's not needed.

I am quite in favor of using `staging` for Python, since it should affect much more packages than this one.
