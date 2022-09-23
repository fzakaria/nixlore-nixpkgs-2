From: "ylecornec" <ylecornec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage: provide a way to run the tests, maybe have a `bazelTestTarget` ?
Date: Fri, 23 Sep 2022 07:57:13 +0000
Message-ID: <190095.c1255904065@nixpkgs.nixlore.dev>
In-Reply-To: <190095@nixpkgs.nixlore.dev>
References: <190095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190095#issuecomment-1255904065
X-GitHub-Login: ylecornec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, adding a `bazelTestTargets` attibute and running these tests before the actual build seems to work (I tested it on the `verible` package).

I will clean the code a bit and open a PR.
