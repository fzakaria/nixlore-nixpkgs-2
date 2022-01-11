From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodejs-{17,16,14,12}_x: security updates
Date: Tue, 11 Jan 2022 18:36:36 +0000
Message-ID: <154474.r849588815@nixpkgs.nixlore.dev>
In-Reply-To: <154474@nixpkgs.nixlore.dev>
References: <154474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154474#pullrequestreview-849588815
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`
nix-build -A nixosTests.peertube -A nixosTests.matrix-appservice-irc -A nixosTests.gitlab -A nixosTests.firefox 
`
(just quickly chosen based on rebuilds)

Edit: I f*ed up - wrong branch

Edit2: Also seems to work on this branch
