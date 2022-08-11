From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 22.1.4 -> 22.1.6
Date: Thu, 11 Aug 2022 19:07:27 +0000
Message-ID: <186086.c1212381076@nixpkgs.nixlore.dev>
In-Reply-To: <186086@nixpkgs.nixlore.dev>
References: <186086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186086#issuecomment-1212381076
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `mesa.passthru.tests` tests on Darwin failed in ofborg with dependency-building issues in staging. But the patch was already tested against nixpkgs-unstable in links stated in the PR's topic.

- `mesa.passthru.tests` tests on Linux succeeded in ofborg.

![Demo in my PC](https://user-images.githubusercontent.com/1368952/184219789-3561222b-2392-4cdb-a684-7e2af63c297c.png)
