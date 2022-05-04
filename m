From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elixir and Erlang RELEASE_COOKIE: let's reach consensus on what to do to fix the current mess
Date: Wed, 04 May 2022 22:41:57 +0000
Message-ID: <166229.c1118000571@nixpkgs.nixlore.dev>
In-Reply-To: <166229@nixpkgs.nixlore.dev>
References: <166229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166229#issuecomment-1118000571
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no compelling reason why we shouldn't simply wrap all mix release builds. A patch is more maintenance and wrapping a program can be considered to be cheap enough we don't need to care on all NixOS targets.

And absolutely, I'll start work on it.
