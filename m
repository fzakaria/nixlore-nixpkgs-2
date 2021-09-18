From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sat, 18 Sep 2021 12:58:53 +0000
Message-ID: <130441.c922273044@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922273044
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised this is a problem.  I was under the impression that absolutely no Haskell stuff built with pkgsMusl recently, until @nh2 fixed it in https://github.com/NixOS/nixpkgs/pull/129289.  

After https://github.com/NixOS/nixpkgs/pull/129289, the integer-simple builds still didn't work, so they were marked broken in this PR.

I thought that https://github.com/NixOS/nixpkgs/pull/129289 was really just a strict improvement, even if it didn't get the integer-simple stuff working.

Although it would be nice if someone looked into why the integer-simple builds aren't working.
