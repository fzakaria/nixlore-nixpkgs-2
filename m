From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: basename of writeFile does not equal passed name
Date: Tue, 28 Dec 2021 10:40:34 +0000
Message-ID: <147769.c1002004602@nixpkgs.nixlore.dev>
In-Reply-To: <147769@nixpkgs.nixlore.dev>
References: <147769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147769#issuecomment-1002004602
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think `writeTextDir` is what you're looking for @roberth.
You can find (sparse) documentation [here](https://nixos.org/manual/nixpkgs/stable/#trivial-builder-writeText) and its implementation (with example) [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/trivial-builders.nix#L151-L167).
