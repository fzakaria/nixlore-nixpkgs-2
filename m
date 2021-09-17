From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Spark: init module
Date: Fri, 17 Sep 2021 09:51:22 +0000
Message-ID: <137429.c921665471@nixpkgs.nixlore.dev>
In-Reply-To: <137429@nixpkgs.nixlore.dev>
References: <137429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137429#issuecomment-921665471
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you confirm the manual builds and renders properly?

Some developers at work have been testing workloads on a nix-based test cluster. Everything seems to work. However during the deployment process I found myself relying on overrideAttrs too much for setting the pythonpath for spark. I'll modify the package to support this more easily, run some tests and finalize this PR in a few hours and ping you.

> Does a NixOS test make sense?

Yes, tests would be useful to have. I'm not too familiar with writing them, but I'll give it a go. Should I add it to this PR or make one after this?
