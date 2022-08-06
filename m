From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] exim: 4.95 -> 4.96
Date: Sat, 06 Aug 2022 21:56:23 +0000
Message-ID: <185487.c1207288469@nixpkgs.nixlore.dev>
In-Reply-To: <185487@nixpkgs.nixlore.dev>
References: <185487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185487#issuecomment-1207288469
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ivd38/exim_invalid_free
https://github.com/ivd38/exim_overflow
either need IMHO strange config to trigger, although running exim with "strange" config is basically just "running exim".

so what are the other maintainers guesses, which is more likely? users being affected by these issues or users using the removed options?
