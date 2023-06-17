From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.systems.equals`
Date: Sat, 17 Jun 2023 21:01:31 +0000
Message-ID: <237512.c1595860246@nixpkgs.nixlore.dev>
In-Reply-To: <237512@nixpkgs.nixlore.dev>
References: <237512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237512#issuecomment-1595860246
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, making sure people use this everywhere instead of `==` is going to be an endless game of whack-a-mole.  Not to mention situations where people use `==` on attrsets which contain `fooPlatform`s as subcomponents.
