From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Buildstream (1 and 2)
Date: Wed, 30 Oct 2024 22:45:30 +0000
Message-ID: <248000.c2448598384@nixpkgs.nixlore.dev>
In-Reply-To: <248000@nixpkgs.nixlore.dev>
References: <248000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248000#issuecomment-2448598384
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got Buildstream V2 packaged though. The only thing is that I've put a Python dep - `pyroaring` - in the `let` binding. 

@beh-10257 @orowith2os Can you test the Buildstream derivation I've pushed to my fork? Needs a bit of a tidy up, but I'm open to input. The command to run the main `bst` executable is:

> $ nix run github:shymega/nixpkgs/add-buildstream-v2-pkg#buildstream2

Thank you :-)
