From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: fix plenary rockspec
Date: Sat, 14 Aug 2021 15:03:14 +0000
Message-ID: <133785.c898905250@nixpkgs.nixlore.dev>
In-Reply-To: <133785@nixpkgs.nixlore.dev>
References: <133785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133785#issuecomment-898905250
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickHU Hmm that's odd because my change should exactly do that, i.e. sync
the rockspec and the git checkout. Have you tried out my change or is it
just a feeling that it doesn't work? I'm asking because I have a very
similar change in my overlay (
https://github.com/michaeladler/nur-packages/blob/master/pkgs/lua-modules/default.nix)
and it works like a charm. I can't try it myself at the moment because I
don't have access to my computer right now :)
