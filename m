From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettierd: add darwin to supported platforms
Date: Thu, 13 Jul 2023 17:01:37 +0000
Message-ID: <243296.c1634594276@nixpkgs.nixlore.dev>
In-Reply-To: <243296@nixpkgs.nixlore.dev>
References: <243296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243296#issuecomment-1634594276
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it work on both x86_64 and aarch64? Could you test with Rosetta if you're on Apple Silicon?

I've only tested with aarch64-darwin, but it's likely a better idea to assume it builds and expect a potential bug report -> fix than to add platforms one by one as they are tested (because I can't afford that many macs)
