From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] eukleides: specify texlive dependencies instead of buildInputs
Date: Tue, 25 May 2021 19:40:55 +0000
Message-ID: <123242.c848209277@nixpkgs.nixlore.dev>
In-Reply-To: <123242@nixpkgs.nixlore.dev>
References: <123242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123242#issuecomment-848209277
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assumed it was required for building the package's documentation, but I just guessing really.

That could be the case, not every package brings its own texlive, maybe `texinfo` was like this.

At any rate, the core binaries (`eukleides` and `euktopst`) work without texlive. `euktoeps` could benefit from wrapping `scheme-small`, but it's another place where the user's texlive might be a better choice.

I have sent an email to the creator about the transparency fix.
