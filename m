From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: expose tunable configuration options for integral generation
Date: Sat, 03 Dec 2022 01:03:01 +0000
Message-ID: <202658.c1335995502@nixpkgs.nixlore.dev>
In-Reply-To: <202658@nixpkgs.nixlore.dev>
References: <202658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202658#issuecomment-1335995502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately again, it is a quite performance critical part of quantum chemistry.

nixpkgs is a general purpose linux distribution. If you need really specific compile flags to that level and granularity that cannot be generalized, I would highly recommend to start a side project that can fulfill that exact need. Then you most likely also want to compile with AVX which we are not going to do for a while.

> Then again I see no harm more options cause to Nixpkgs.

It is a maintenance burden and makes the code more complex than it needs to be. Also those flags are not tested or understood by most maintainers so the package will be less good maintained and in case of breakages likely just marked broken.
