From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: add `package` Option
Date: Thu, 11 May 2023 15:22:50 +0000
Message-ID: <231096.c1544192515@nixpkgs.nixlore.dev>
In-Reply-To: <231096@nixpkgs.nixlore.dev>
References: <231096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231096#issuecomment-1544192515
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, sorry, @kai-tub^^ I was a bit in a hurry and overlooked the _First-time contributor_ badge.
> 
> Welcome to nixpkgs nonetheless! :sweat_smile: I can elaborate my reasoning behind each review suggestion, if you want. Just let me know :)

Hey @IndeedNotJames, no worries.
I bet there is quite a lot going on in this repository and it is probably easy to miss the badge (didn't even know there was such a badge)

I think I understood your comments, once I found the documentation. Or rather found the comments in `nixpkgs` directly, as I couldn't seem to find the `getExe` documentation.

> Just a fairly old race condition. (Odds are against us today :sweat_smile:)

Thank you very much for investigating the issue!
The flakey tests were actually the main reason why I wanted this option, as `vector` was frequently failing in CI...

> E.g. nixos/vector: add package option

Ah, yes. I missed that part. I will do it better next time. :)
But one remaining question:

> The guidelines and manual(s) can be a bit confusing ¯\_(ツ)_/¯

Does this mean that I shouldn't have force pushed?
If yes, than I can also fix the commit message if you don't mind running CI yet again :sweat_smile:
