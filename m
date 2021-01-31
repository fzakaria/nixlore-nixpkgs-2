From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 31 Jan 2021 18:22:41 +0000
Message-ID: <100655.c770426466@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-770426466
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About my 32 bit problem, I fixed it, there was an error in my build of 32 bit capsule, that's why it was only using the 64 bit one. Now 32 bit games work, but somewhere along the way I broke 64 bit again.

@jbalme, I skimmed your expression (I'm late for something, but I really wanted to answer here first) and it seems like you're trying to avoid rebuilding the world due to changing glibc. Although your expression is a bit different than what I ended up with, I also tried mounting a cache in-place, but was met with all kinds of weird errors from the Steam Client. That's why I am trying a somewhat global approach. If it works for you, it'd be awesome, but I think we won't be that lucky. Do try it, though.
