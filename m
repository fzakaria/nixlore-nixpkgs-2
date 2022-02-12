From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: Use `fetchFromGitHub` instead of `fetchurl`.
Date: Sat, 12 Feb 2022 18:45:14 +0000
Message-ID: <155012.c1037385518@nixpkgs.nixlore.dev>
In-Reply-To: <155012@nixpkgs.nixlore.dev>
References: <155012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155012#issuecomment-1037385518
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I definitely in favor of using bots, I found this idea amazing !
> 
> What I just suggesting here is to use `fetchFromGitHub` so the bot is able to provide a new PR automatically when a new tag is published. What I'm suggesting here is precisely to use the bot and reduce the manual mambo-jambo.

Then you should do more than merely change the fetcher, because surprise, different sources do not necessarily correspond to the same output.

> 
> AFAIK, `r-ryantm` [has never been involved into updating PHP in the past](https://github.com/NixOS/nixpkgs/issues?q=php+author%3Ar-ryantm) and using `fetchFromGitHub` would definitely fix that.

Then you at least should investigate if the source can be replaced instead of supposing it.

Further, remember that r-ryantm is just a dumb builder. If github sources need some preparation, it is your job to provide them (and provide that they will not break in future releases).
