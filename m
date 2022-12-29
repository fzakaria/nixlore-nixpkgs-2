From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-limiter: fix src non-reproducibility
Date: Thu, 29 Dec 2022 17:25:03 +0000
Message-ID: <194086.c1367478589@nixpkgs.nixlore.dev>
In-Reply-To: <194086@nixpkgs.nixlore.dev>
References: <194086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194086#issuecomment-1367478589
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will return very weird information when `get_keywords()` is called. Maybe we should use `fetchPypi`?

I don't know about `get_keywords`. When switching to `fetchPypi` I can see that there are no tests in either 2.6.2 and 2.9.2 source tarballs.
