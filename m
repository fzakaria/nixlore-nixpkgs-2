From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: default name to "" when root isn't a path in developPackage
Date: Sat, 08 May 2021 10:58:51 +0000
Message-ID: <103063.c835293887@nixpkgs.nixlore.dev>
In-Reply-To: <103063@nixpkgs.nixlore.dev>
References: <103063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103063#issuecomment-835293887
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The more cosmetic solution to this would be using something like this: <https://cs.tvl.fyi/depot/-/blob/nix/utils/default.nix#L20-59>. Depending on how relevant the `name` it may not be worth it to enter the territory of `builtins.unsafe*` in order to solve solve the problem.
