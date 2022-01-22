From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: Use `fetchFromGitHub` instead of `fetchurl`.
Date: Sat, 22 Jan 2022 16:56:30 +0000
Message-ID: <155012.c1019308557@nixpkgs.nixlore.dev>
In-Reply-To: <155012@nixpkgs.nixlore.dev>
References: <155012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155012#issuecomment-1019308557
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I definitely in favor of using bots, I found this idea amazing !

What I just suggesting here is to use `fetchFromGitHub` so the bot is able to provide a new PR automatically when a new tag is published.
What I'm suggesting here is precisely to use the bot and reduce the manual mambo-jambo.

AFAIK, `r-ryantm` [has never been involved into updating PHP in the past](https://github.com/NixOS/nixpkgs/issues?q=php+author%3Ar-ryantm) and using `fetchFromGitHub` would definitely fix that.
