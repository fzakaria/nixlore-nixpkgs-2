From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.bayesian-optimization: Fix broken tests
Date: Tue, 06 Sep 2022 07:48:12 +0000
Message-ID: <181205.c1237782481@nixpkgs.nixlore.dev>
In-Reply-To: <181205@nixpkgs.nixlore.dev>
References: <181205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181205#issuecomment-1237782481
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there anything that prevents this to be merged?

@superherointj suggested to add `pythonImportsCheck`. This can be simply done by adding the following line:
```nix
pythonImportsCheck = [ "bayes_opt" ];
```
However, I don't think it is necessary, because the test suite (fixed by this PR) imports the package as well and does much more than the import test.
