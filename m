From: "theduke" <theduke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris2: all compilations fail
Date: Sat, 01 Aug 2020 08:42:36 +0000
Message-ID: <94381.c667496753@nixpkgs.nixlore.dev>
In-Reply-To: <94381@nixpkgs.nixlore.dev>
References: <94381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94381#issuecomment-667496753
X-GitHub-Login: theduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, very weird. 

I nuked my `.nix-profile` and `.nix-defexpr`, did a `nix-env -e '*'` re-intialized my `home-manager` setup, and then installed `idris2` again. 

It's working now. And I reckon it's pretty much impossible to trace down where this came from...
