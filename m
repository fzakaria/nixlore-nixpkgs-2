From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cachelib: 0.8.0 -> 0.9.0
Date: Mon, 27 Jun 2022 22:24:33 +0000
Message-ID: <179280.c1167984501@nixpkgs.nixlore.dev>
In-Reply-To: <179280@nixpkgs.nixlore.dev>
References: <179280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179280#issuecomment-1167984501
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer the expectation is the opposite. It's testing caching, so the test sleeps, but then expects to see the same cached time value in response. I'll be able to run this properly and check the failure in a couple hours.
