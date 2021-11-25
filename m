From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keyring: 23.2.1 -> 23.3.0
Date: Thu, 25 Nov 2021 17:58:23 +0000
Message-ID: <147334.c979394339@nixpkgs.nixlore.dev>
In-Reply-To: <147334@nixpkgs.nixlore.dev>
References: <147334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147334#issuecomment-979394339
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you name your commit python39Packages.keyring then ofborg will build the package automatically.

This is true of anything before the `:`.

I think @dotlambda wanted to just test it on both 38 and 39. Which ofborg should get a cache hit on the 39
