From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.05] volk: 2.4.1 -> 2.5.0
Date: Wed, 30 Jun 2021 18:33:11 +0000
Message-ID: <128616.c871636068@nixpkgs.nixlore.dev>
In-Reply-To: <128616@nixpkgs.nixlore.dev>
References: <128616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128616#issuecomment-871636068
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can realistically make the claim (that it doesn't cause user regressions) about a release that changes at least one function name, adds extra `#IFDEF` checks that could prevent compilation of code that previously built, changes the algorithm some functions use... this is not my idea of "stability".
