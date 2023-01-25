From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix the problem of forgotten `runHook {pre,post}*` calls
Date: Wed, 25 Jan 2023 09:26:16 +0000
Message-ID: <175605.c1403316719@nixpkgs.nixlore.dev>
In-Reply-To: <175605@nixpkgs.nixlore.dev>
References: <175605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175605#issuecomment-1403316719
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I guess the question is whether we want to break people's code or do a treewide? I'd favor the latter. We could deprecate the setting of `*Phase` in the long run.
