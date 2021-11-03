From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Wed, 03 Nov 2021 15:30:13 +0000
Message-ID: <144253.c959453047@nixpkgs.nixlore.dev>
In-Reply-To: <144253@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#issuecomment-959453047
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> As written I've enabled the test suite. However, it is huge and runs for at least 2 h on my 10 cores and some single test are failing and need to be disabled. I guess it might be better to disable the full test suite? What do you think?

Even PySCF mainline doesn't run all tests that they include in their source: https://github.com/pyscf/pyscf/blob/master/.github/workflows/run_tests.sh

Here are the tests that I excluded, feel free to use it as a starting point. I think tests typically ran for about 20-30 mins with all these disabled? https://github.com/drewrisinger/nur-packages/blob/77d8267ff1b432c76ae90fc57db9e9787640137f/pkgs/python-modules/pyscf/default.nix#L94-L255
