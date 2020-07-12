From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Always set imageTag attribute
Date: Sun, 12 Jul 2020 22:04:54 +0000
Message-ID: <92934.c657282142@nixpkgs.nixlore.dev>
In-Reply-To: <92934@nixpkgs.nixlore.dev>
References: <92934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92934#issuecomment-657282142
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, sorry for the change, and thanks for the tests!

The duplication of logic between `streamLayeredImage` and `buildImage` start to be an issue, so I guess there is some benefit to merge those two code paths at one point (of course not in the scope of this PR).
