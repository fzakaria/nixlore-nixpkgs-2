From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phosh: PIN unlock issue
Date: Tue, 18 May 2021 03:33:23 +0000
Message-ID: <123435.c842799402@nixpkgs.nixlore.dev>
In-Reply-To: <123435@nixpkgs.nixlore.dev>
References: <123435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123435#issuecomment-842799402
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I probably misexplained a bit here: we're not using the manjaro pam bit at all.

https://github.com/NixOS/nixpkgs/blob/fc2e0709f03fe1d364a43ebc280ee509c3340217/nixos/modules/programs/phosh.nix#L150-L155

So I suspect those are not good at all.

When using the manjaro bit verbatim, you just can't unlock!

I guess adding `phosh` to that list you linked to could do it too? If the other snippet is removed.
