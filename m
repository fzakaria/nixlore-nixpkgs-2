From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix is broken on nixos-20.09
Date: Mon, 04 Jan 2021 17:24:21 +0000
Message-ID: <108246.c754106020@nixpkgs.nixlore.dev>
In-Reply-To: <108246@nixpkgs.nixlore.dev>
References: <108246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108246#issuecomment-754106020
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen this error message when something else was wrong. Cabal2nix seems to fall back to other fetching methods in some cases. That won't work in the sandbox of course. It should only try to use the local package and just report what's wrong. I don't remember the exact error condition, but probably something like a missing cabal file, wrong path. That kind of thing.
