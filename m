From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgpiod 2.0.1 -> 2.0.1 change hash to the correct one
Date: Wed, 09 Aug 2023 10:26:34 +0000
Message-ID: <246252.c1671066707@nixpkgs.nixlore.dev>
In-Reply-To: <246252@nixpkgs.nixlore.dev>
References: <246252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246252#issuecomment-1671066707
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adminy greetings !

I am just wondering about

` Tested compilation of all packages that depend on this change using nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD". Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)`

While this PR fixes hash, there are still packages broken by version bump, running `nixpkgs-review` should have indicated this.

Please don't worry, as I am not trying to do any blaming or anything like that. I am just trying to understrand what went wrong with the process. We can always fix broken builds :-) but preventing them in the first place is even better :-)
