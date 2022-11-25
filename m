From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: use Z3 4.8
Date: Fri, 25 Nov 2022 22:38:40 +0000
Message-ID: <202928.c1327917713@nixpkgs.nixlore.dev>
In-Reply-To: <202928@nixpkgs.nixlore.dev>
References: <202928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202928#issuecomment-1327917713
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is also a simpler way to test, just run `isabelle build -b HOL-SMT_Examples`, that should be enough

I don't care enough to test anything.
This could be done in a `checkPhase` however in order to prevent breakage by people who don't actually use the package in the future.
