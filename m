From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please remove the game assets from Wargus
Date: Fri, 30 Dec 2022 05:32:42 +0000
Message-ID: <208078.c1367736660@nixpkgs.nixlore.dev>
In-Reply-To: <208078@nixpkgs.nixlore.dev>
References: <208078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208078#issuecomment-1367736660
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are more details [here](https://github.com/NixOS/nixpkgs/pull/208180/files#r1059063458). The eventual runtime contents of `$out/share/games/stratagus/wargus` is actually two sets of files. One set is generated during build/install and the other is transformed game assets from `wartool -v -r <CD extract>/DATA`. Have a look at the source @winterqt, maybe either or both sets of files can be patched to come from somewhere dynamic?
