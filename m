From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Clean up how linux and gcc config is specified
Date: Sun, 20 Dec 2020 10:01:02 +0000
Message-ID: <107214.r555998619@nixpkgs.nixlore.dev>
In-Reply-To: <107214@nixpkgs.nixlore.dev>
References: <107214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107214#pullrequestreview-555998619
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some little corrections, but as you said this is generally still quite WIP so I haven't reviewed everything.

Thoughts:
 - This seems to make sense
 - but what exactly is the purpose of these platforms anyway? Kernel config is quite irrelevant to stdenv, and my impression is that that's the main thing differentiating platforms of the same arch from each other. Meanwhile things like linux's ARCH should probably be implied by `system` or similar…
