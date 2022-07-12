From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: unbreak postgrest dependencies
Date: Tue, 12 Jul 2022 10:36:16 +0000
Message-ID: <181110.c1181599004@nixpkgs.nixlore.dev>
In-Reply-To: <181110@nixpkgs.nixlore.dev>
References: <181110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181110#issuecomment-1181599004
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least `hasql-implicits` compiles fine for me, maybe an issue specific to darwin?

Ah you're right, `hasql-implicits` doesn't have tests. It's just `hasql-dynamic-statements` that does (which was transitively broken previously). I'll fix up the commits and rebase on top of haskell-updates.
