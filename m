From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/modules: improve errors for `options`/`config`-mixups
Date: Wed, 25 Aug 2021 22:35:27 +0000
Message-ID: <131205.c905921455@nixpkgs.nixlore.dev>
In-Reply-To: <131205@nixpkgs.nixlore.dev>
References: <131205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131205#issuecomment-905921455
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a function called `withRecursion` where you can do something like `lib.generators.whatever-you-like {} (lib.generators.withRecursion { depthLimit = 10; } your-value)`. I'm not entirely sure, but is this the direction you'd like to go in? I'm open for further suggestions, of course :)
