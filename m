From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.[psautohint, afdko]: disable slow & failing tests
Date: Thu, 10 Dec 2020 14:42:45 +0000
Message-ID: <106464.c742563689@nixpkgs.nixlore.dev>
In-Reply-To: <106464@nixpkgs.nixlore.dev>
References: <106464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106464#issuecomment-742563689
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense!  The build process of `noto-fonts-emoji` (and `twitter-color-emoji` as a matter of fact) are extremely slow indeed.

Concerning the test suites: As said I don't really have an opinion on whether we should disable tests to reduce build time. As I don't have push access I'm automatically relieved of this decision at least :) 

We should however definitely disable `test_hashmap_old_version` in `psautohint`.
