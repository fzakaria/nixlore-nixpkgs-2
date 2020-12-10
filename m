From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.[psautohint, afdko]: disable slow & failing tests
Date: Thu, 10 Dec 2020 10:07:01 +0000
Message-ID: <106464.r549036679@nixpkgs.nixlore.dev>
In-Reply-To: <106464@nixpkgs.nixlore.dev>
References: <106464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106464#pullrequestreview-549036679
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for identifying the flaky test! I was meaning to do that.

I'm personally not too concerned about build times, but I don't think there's a reason why we absolutely _have_ to enable all tests.

How come you had to build `psautohint` btw? I was under the impression `psautohint` would only need to be built if you'd have to build `noto-fonts-emoji` or `twitter-color-emoji` from scratch…
