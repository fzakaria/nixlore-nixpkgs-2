From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caddy: Caddyfile input is not formatted
Date: Tue, 14 Feb 2023 23:13:35 +0000
Message-ID: <216149.c1430516078@nixpkgs.nixlore.dev>
In-Reply-To: <216149@nixpkgs.nixlore.dev>
References: <216149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216149#issuecomment-1430516078
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Being the author of #215369, could I have done something differently, so this wouldn't have happened?

That error was would I would think of as pretty self-contained.
It was introduced in that PR and fixed in a follow-up commit in the very same PR.
The final commit dates were just 5 minutes apart (rebasing with`--reset-author-date`).

So I don't quite understand how this happened?
The only thing I can think of is somehow picking another commit between those two above-mentioned commits.
But I don't think that's a thing.

I guess I am just missing something obvious here? :eyes: 

---

Edit: sent my comment bit too early, slipped on ctrl+return
