From: "lxea" <lxea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fishnet
Date: Wed, 27 Jan 2021 19:58:43 +0000
Message-ID: <110678.c768539940@nixpkgs.nixlore.dev>
In-Reply-To: <110678@nixpkgs.nixlore.dev>
References: <110678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110678#issuecomment-768539940
X-GitHub-Login: lxea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This config was working for me as far as showing fishnet logo etc, however the stockfish that it extracts to /tmp were giving me issues, you need to provide your user key for it to get that far though.

I think the binaries in assets/ need to be unzipped and have their contents patched with so they can find C++ libs, and im not sure that will lead to particularly reproducible builds which is less than ideal

if you git clone --recursive $fishnet_repo and unxz/ldd one of the assets binaries it might be more easy to test if you dont have a lichess key
