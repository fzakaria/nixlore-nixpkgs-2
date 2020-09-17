From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmidecode version bump to 3.2.8
Date: Thu, 17 Sep 2020 19:26:03 +0000
Message-ID: <98171.c694448717@nixpkgs.nixlore.dev>
In-Reply-To: <98171@nixpkgs.nixlore.dev>
References: <98171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98171#issuecomment-694448717
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, this is not truly "3.2.8", upstream still refers to it as 3.2...

We don't have a way to differentiate between versions of unversioned patched-up software defined and/or documented. Nothing similar to what I believe debian does, adding "+n" where n is the amount of debian-specific updates the package had.

This is causing only an issue with `nix-env`, as far as I can tell. Thus, I don't know what is the best way to approach this problem.
