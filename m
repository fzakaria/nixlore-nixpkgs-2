From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 19 -> 20; GHC 9.0.2 -> 9.2.4
Date: Fri, 25 Nov 2022 23:58:40 +0000
Message-ID: <202022.c1327934315@nixpkgs.nixlore.dev>
In-Reply-To: <202022@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022#issuecomment-1327934315
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`language-javascript` uses `utf8-light` which is used a fair bit. This breaks for example `git-annex` which is a blocker for us.

There is no immediate hurry, I think we are aiming for something like 2-4 weeks to get on top of most of the regressions.
