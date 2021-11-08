From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] djbdns: fix crash due to data ulimit
Date: Mon, 08 Nov 2021 19:54:05 +0000
Message-ID: <145093.r800546012@nixpkgs.nixlore.dev>
In-Reply-To: <145093@nixpkgs.nixlore.dev>
References: <145093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145093#pullrequestreview-800546012
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This combines my patch in #119066 and a test equivalent to #123131 so I'm fine with it.
I'd prefer to run more requests as the problem is related to hard-to-predict memory issues (I used 100, an arbitrary number larger than needed (bug triggered around the 10th iteration) with a acceptable runtime (4-5 seconds here).

Could you also add the link between the package and the test like https://github.com/NixOS/nixpkgs/pull/123131/commits/fa09d5d4d43b164fdc0e6f4426c28c14683cc3e2?
