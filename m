From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findup: 1.1 -> 1.1.1
Date: Fri, 07 Jul 2023 17:53:44 +0000
Message-ID: <241985.r1519385262@nixpkgs.nixlore.dev>
In-Reply-To: <241985@nixpkgs.nixlore.dev>
References: <241985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241985#pullrequestreview-1519385262
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need to split these commits up, I recommend you have one commit each for:
1. Bumping the package
2. Replacing `hiljusti` with `booniepepper`.

You'll also need to update all the packages you maintain, which seems to be `findup` and `sigi`. Those can happen in the same commit where you update your name.

Thanks!
