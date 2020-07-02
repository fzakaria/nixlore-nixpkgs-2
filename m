From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix #91570 cassandra driver
Date: Thu, 02 Jul 2020 20:44:20 +0000
Message-ID: <91662.c653212257@nixpkgs.nixlore.dev>
In-Reply-To: <91662@nixpkgs.nixlore.dev>
References: <91662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91662#issuecomment-653212257
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But at the end, I get: `Ran 0 tests in 0.000s`. I'm somehow doing the wrong thing here.

Not all packages configured `python setup.py test` (not to mention it's deprecated). sometimes you need to run the test suite as upstream describes
