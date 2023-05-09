From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-test: init at 1.31.1
Date: Tue, 09 May 2023 13:58:57 +0000
Message-ID: <227071.c1540181846@nixpkgs.nixlore.dev>
In-Reply-To: <227071@nixpkgs.nixlore.dev>
References: <227071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227071#issuecomment-1540181846
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sure you could sell @toto for a shitton of money, if only to https://en.wikipedia.org/wiki/Toto_Ltd. 

@samhh Absolutely, the playwright-driver version must match the package version ! we could add a warning to check that 
the playwright python package has this script to update the driver that I might have broken ?! 
https://github.com/teto/nixpkgs/blob/3beded5aa4b3e20e510b2eea292c3f49fbe44341/pkgs/development/python-modules/playwright/update.sh#L24
I dont know if nix-update can replace that script (probably not) but I guess the last lines should be moved to pkgs/development/web/playwright/

I have spent my plawyright FOSS credits but I am happy to review PRs if you wanna update the package. 


pkgs/development/web/playwright-test/wrapped.nix was written manually but depends on the driver version. Updating the driver and running `pkgs/development/web/playwright-test $ node2nix -i package.json` (from memory)  should work
