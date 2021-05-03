From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: lib/flake
Date: Mon, 03 May 2021 18:44:04 +0000
Message-ID: <119967.c831456213@nixpkgs.nixlore.dev>
In-Reply-To: <119967@nixpkgs.nixlore.dev>
References: <119967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119967#issuecomment-831456213
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I beleive @Infinisil is right, and I'm glad you brought that up. I'm coming from having done a git-filter-tree operation which places this into a separate repo but keeping disconnected git histories in sync is too brittle over time.

By compromising on this, this PR does not implement a lot more than a conceptual separation: the caller can officially claim / state to not depend on _the whole of_ nixpkgs.
