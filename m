From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.82.0 -> 7.83.0
Date: Sat, 30 Apr 2022 05:49:51 +0000
Message-ID: <170654.c1113924857@nixpkgs.nixlore.dev>
In-Reply-To: <170654@nixpkgs.nixlore.dev>
References: <170654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170654#issuecomment-1113924857
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000

> It would be nice if you could update curl when a new version is out and add patches when CVEs are known. Also there are other topics like http3 which need some attention. Also it would be nice if not literally everything would be rebuild when changing curl but I am not sure how realistic that is.

I'm happy to update the `curl` package when new releases come out and backport fixes (as long as can learn all the places I need to do that), but in terms of fixing more fundamental issues like everything rebuilding, I think that's beyond my current abilities.
