From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: no sounds in 32 bit games
Date: Sat, 07 Nov 2020 22:15:10 +0000
Message-ID: <102828.c723501914@nixpkgs.nixlore.dev>
In-Reply-To: <102828@nixpkgs.nixlore.dev>
References: <102828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102828#issuecomment-723501914
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmmm. I wonder if creating a fresh user, logging in as that, and rechecking would change anything (quite likely not, of course)

That actually worked... o.0
I'm not sure why, I think that had to do something with wineprefixes.
I deleted ~/.wine on main user, launched the game, got my precious sound.

note: i was using wine-staging for Your Turn To Die (doesn't 'just work' on 5.0), perhaps wineprefixes got mangled or something?
