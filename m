From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv: normalize attributes where setup.sh makes no distinction
Date: Thu, 17 Nov 2022 15:29:29 +0000
Message-ID: <201131.c1318806372@nixpkgs.nixlore.dev>
In-Reply-To: <201131@nixpkgs.nixlore.dev>
References: <201131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201131#issuecomment-1318806372
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't promise that the performance cost can be overcome.

Perhaps at some point a fresh and more modular replacement for `mkDerivation` may fix this problem out of the box, but that's highly speculative and years from now.
