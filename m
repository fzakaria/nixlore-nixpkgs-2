From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.[psautohint, afdko]: disable slow & failing tests
Date: Thu, 10 Dec 2020 14:59:12 +0000
Message-ID: <106464.r549282126@nixpkgs.nixlore.dev>
In-Reply-To: <106464@nixpkgs.nixlore.dev>
References: <106464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106464#pullrequestreview-549282126
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We should however definitely disable `test_hashmap_old_version` in psautohint until the issue is resolved upstream.

I'm indifferent about disabling tests for build speed reasons.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
