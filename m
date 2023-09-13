From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: minimal documentation of supported platforms
Date: Wed, 13 Sep 2023 08:45:32 +0000
Message-ID: <254741.c1717205639@nixpkgs.nixlore.dev>
In-Reply-To: <254741@nixpkgs.nixlore.dev>
References: <254741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254741#issuecomment-1717205639
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally we'd be able to express platform support as a percentage of packages that build successfully.

More like percentages of some well-defined core package sets, so that technical trade-offs about building `python3*Packages` don't change the stats when not warranted.
