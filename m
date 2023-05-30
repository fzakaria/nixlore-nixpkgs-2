From: "rake5k" <rake5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pycaption: Disable tests
Date: Tue, 30 May 2023 19:21:17 +0000
Message-ID: <234418.c1568956307@nixpkgs.nixlore.dev>
In-Reply-To: <234418@nixpkgs.nixlore.dev>
References: <234418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234418#issuecomment-1568956307
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or can we patch it with the commits from [pbs/pycaption#305](https://github.com/pbs/pycaption/pull/305)?

I considered this as well but decided against it since it does only affect the tests. We can pull in the fix as soon as it is merged upstream.
