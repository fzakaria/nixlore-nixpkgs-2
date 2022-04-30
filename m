From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sat, 30 Apr 2022 22:31:18 +0000
Message-ID: <119132.c1114064521@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-1114064521
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hints. I attempted to override tesla and plug, but elixir kept complaining and in the end it looked like I'd need to override every single package in the closure… So I kept my original fix for starters. At least the integration test still passes.

Edit: You can find my failed attempts here: https://github.com/erictapen/nixpkgs/tree/mobilizon
