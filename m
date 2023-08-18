From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carbon-now-cli: use buildNpmPackage
Date: Fri, 18 Aug 2023 15:19:12 +0000
Message-ID: <249877.c1684072041@nixpkgs.nixlore.dev>
In-Reply-To: <249877@nixpkgs.nixlore.dev>
References: <249877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249877#issuecomment-1684072041
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using `PLAYWRIGHT_BROWSERS_PATH=${playwright-driver.browsers}` but then it tries to use Chrome which `playwright-driver.browsers` doesn't come with so it still fails.
