From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pbr: enable tests, adopt into openstack team
Date: Mon, 13 Sep 2021 17:27:31 +0000
Message-ID: <137566.c918412346@nixpkgs.nixlore.dev>
In-Reply-To: <137566@nixpkgs.nixlore.dev>
References: <137566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137566#issuecomment-918412346
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build .#python3Packages.pbr.passthru.tests.pytest`

> ERROR: Could not find a version that satisfies the requirement autopage>=0.4.0 (from cliff) (from versions: none)
       > ERROR: No matching distribution found for autopage>=0.4.0

After cherry pick of #137557 autopage/cliff, tests worked.

`Ran: 210 tests in 23.7404 sec.
 - Passed: 188
 - Skipped: 22
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 0
Sum of execute time for each test: 96.3785 sec.`
