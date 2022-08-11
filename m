From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lsqlite3complete: init at 0.9.5-1
Date: Thu, 11 Aug 2022 08:19:56 +0000
Message-ID: <185719.c1211684820@nixpkgs.nixlore.dev>
In-Reply-To: <185719@nixpkgs.nixlore.dev>
References: <185719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185719#issuecomment-1211684820
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I preferred the previous version of this PR with the generated code. 
Ideally I would prefer to merge 
1. https://github.com/nix-community/luarocks-nix/pull/14
2.  https://github.com/NixOS/nixpkgs/pull/185723 with an updated luarocks-nix
3. this

If you are in a hurry, you can restore the previous version of this PR with the fetchurl -> fetchtarball change and we will try to merge the other PRs fast enough that the next lua package set bump doesnt revert the fetchTarball into fetchurl.
