From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyruckus: init at 0.14
Date: Sun, 11 Apr 2021 23:53:48 +0000
Message-ID: <118935.c817395594@nixpkgs.nixlore.dev>
In-Reply-To: <118935@nixpkgs.nixlore.dev>
References: <118935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118935#issuecomment-817395594
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The home-assistant integration is clearly broken when the tests fail like they do.

@SuperSandro2000 Stop merging stuff, when the tests were disabled because they fail and the author isn't telling us why. If home-assistant tests fail there is often a simple explanation, and saying something fails without saying why should be a red flag.

@fabaff You really need to start posting logs of test failures and give better reasoning of why you think the test failures are negligible. The tests don't work because home-assistant pins an older version and there were clearly API changes, that also affect the functionality of the home-assistant components.

Fix in #119196.
