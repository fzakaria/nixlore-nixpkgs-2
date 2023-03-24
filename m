From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] redis: 7.0.9 -> 7.0.10
Date: Fri, 24 Mar 2023 22:08:21 +0000
Message-ID: <222400.r1357496876@nixpkgs.nixlore.dev>
In-Reply-To: <222400@nixpkgs.nixlore.dev>
References: <222400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222400#pullrequestreview-1357496876
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review shows no new failure on x86_64, tests succeed.

The OfBorg failure is caused by the same test than before d257e262760cd181debf0a56d40b6f0192a55f9d / https://github.com/redis/redis/issues/11868

The patch was likely not good enough?
