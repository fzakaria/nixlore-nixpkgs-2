From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zig.hook` probably shouldn't rely on `-Dcpu=baseline`
Date: Sun, 07 Jan 2024 05:55:31 +0000
Message-ID: <247719.c1879964839@nixpkgs.nixlore.dev>
In-Reply-To: <247719@nixpkgs.nixlore.dev>
References: <247719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247719#issuecomment-1879964839
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zig author recommends passing `-target` over `-mcpu=baseline` here as well
https://ziggit.dev/t/exe-files-not-interchangeable-among-identical-linux-systems/2708/6?u=cloudef

I have hacky cross-compiling stdenv here https://github.com/Cloudef/nix-zig-stdenv 
Zig fails on some targets and some projects fail due to compile flags etc...
