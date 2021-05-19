From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Runtime conflict for libpng in ROOT 6.22.08
Date: Wed, 19 May 2021 07:15:43 +0000
Message-ID: <123408.c843814867@nixpkgs.nixlore.dev>
In-Reply-To: <123408@nixpkgs.nixlore.dev>
References: <123408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123408#issuecomment-843814867
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the commit that breaks ROOT is [7d6e0d5](https://github.com/NixOS/nixpkgs/commit/7d6e0d532461eb7bdbddd55df3fdda5fc4dedfb7). The commit immediately before that still has a working ROOT (6.18).

That is helpful. Google says this is an old problem [1], so it has probably to do with incomplete afterimage unvendoring.

[1] https://root-forum.cern.ch/t/tbrowser-is-not-opening/32280
