From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.lists.{findFirstIndex,commonPrefix}`: init
Date: Wed, 19 Jul 2023 15:01:57 +0000
Message-ID: <243520.c1642258657@nixpkgs.nixlore.dev>
In-Reply-To: <243520@nixpkgs.nixlore.dev>
References: <243520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243520#issuecomment-1642258657
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tjni Nice idea! This turned out to work out really well since I was able to reuse a lot of code. I removed `commonPrefixLength` again, it's not really necessary to expose that, it's really just a helper function as you suggested. Instead `findFirstIndex` is now available :)
