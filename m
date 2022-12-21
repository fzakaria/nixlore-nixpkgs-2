From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Wed, 21 Dec 2022 21:37:47 +0000
Message-ID: <207108.c1362115975@nixpkgs.nixlore.dev>
In-Reply-To: <207108@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#issuecomment-1362115975
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the impression this doesn't interact well with `nix shell`: https://asciinema.org/a/Ciq0aex10LmlqCRcPUpO9vlYU

(The flake reference `p` is an alias to `nixpkgs`.)

Edit: this is what happens when the derivation I want to enter is not in my cache: https://asciinema.org/a/lBCvqM85sHL9rnXkqEpiDuZmp
