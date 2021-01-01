From: "BrechtSerckx" <BrechtSerckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: etlegacy
Date: Fri, 01 Jan 2021 20:40:20 +0000
Message-ID: <101187.c753379757@nixpkgs.nixlore.dev>
In-Reply-To: <101187@nixpkgs.nixlore.dev>
References: <101187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101187#issuecomment-753379757
X-GitHub-Login: BrechtSerckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a derivation to work: [gist](https://gist.github.com/BrechtSerckx/e1db24b0780a0ee3e374fc13dec3634e)
This is for the 32-bit build, client only. Run `nix-build` and use the `etl` binary. 

Planning to properly package it and contribute to nixpkgs, but since it's my first package it'll require some more time.
Also planning to get the server and omnibot working.
