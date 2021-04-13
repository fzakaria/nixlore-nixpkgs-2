From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple SBCL versions load wrong ASDF file
Date: Tue, 13 Apr 2021 18:40:18 +0000
Message-ID: <119343.c818969067@nixpkgs.nixlore.dev>
In-Reply-To: <119343@nixpkgs.nixlore.dev>
References: <119343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119343#issuecomment-818969067
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It looks like if I clear out `~/.cache/lorri` and do `nix-collect-garbage`, the store has no SBCL 2.0.8 in it. When I do `nix develop`, the store contains both SBCL 2.0.8 and 2.1.2. I suspect this comes from my dependency [`lisp-overlay`](https://github.com/Nix-Lisp/lisp-overlay) using an older version of SBCL. I wouldn't think that that overlay could infect `clwrapper` in my derivation, though, without infecting my SBCL version? The issue must have more to do with this than my global environment. Maybe I should make an issue there?

Hmm, what that overlay does? And do you mix packages from Nixpkgs and from overlay inside your nix develop?
