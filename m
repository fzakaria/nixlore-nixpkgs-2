From: "rpav" <rpav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: retain libSDL2main.a
Date: Fri, 12 Aug 2022 00:11:16 +0000
Message-ID: <149601.c1212608466@nixpkgs.nixlore.dev>
In-Reply-To: <149601@nixpkgs.nixlore.dev>
References: <149601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149601#issuecomment-1212608466
X-GitHub-Login: rpav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is necessary to get this merged?  I can use an override to get the library built properly, but using `SDL2.dev` itself currently clearly does not have this library.  This makes building things with this dependency break.
