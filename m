From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix succeedOnFailure
Date: Tue, 15 Nov 2022 08:24:50 +0000
Message-ID: <200917.c1314956736@nixpkgs.nixlore.dev>
In-Reply-To: <200917@nixpkgs.nixlore.dev>
References: <200917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200917#issuecomment-1314956736
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp as far as I know, `succeedOnFailure` is just a stdenv concept that does not need anything beyond a normal derivation build to work correctly. Nix does not have a special interpretation of it, and I don't expect Hydra to have it either. (If it does, it will just succeed on Hydra, but still be useful on ofborg and all the other tools)

It does not invert the exit status either, like https://github.com/NixOS/nixpkgs/pull/196251 would.
