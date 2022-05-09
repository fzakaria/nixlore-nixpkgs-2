From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] traefik: add patch for CVE-2022-23632
Date: Mon, 09 May 2022 19:35:26 +0000
Message-ID: <170087.c1121497567@nixpkgs.nixlore.dev>
In-Reply-To: <170087@nixpkgs.nixlore.dev>
References: <170087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170087#issuecomment-1121497567
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, any reason not to enable them generally, particularly on master?

Just that they don't all pass cleanly (I ensured the *added* tests pass), and will probably require some work to get to the bottom of that and/or find a way to disable the ones that don't have a hope of passing.

FWIW I never tend to enable previously disabled tests on stable branches as it could suddenly deny the package to someone on an "obscure" platform (a platform other than the big 4) where we haven't managed to check the tests pass. Fine to do on master, not ok for stable.
