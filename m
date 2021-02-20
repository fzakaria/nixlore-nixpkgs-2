From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] [treewide]: drop some packages that have been broken for over a year
Date: Sat, 20 Feb 2021 16:20:27 +0000
Message-ID: <106625.c782708653@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625#issuecomment-782708653
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (perhaps we should move conversation into a separate issue/RFC)
> 
> I have a concern that it would make it harder to take advantage of previous packaging attempts. Perhaps a broken package only needs some tweaks to unbreak but removing it would make the past attempt harder to find.

I think there is an easy fix. We could add the commit where a package was removed in the message of `nixpkgs/pkgs/top-level/aliases.nix` so that when somebody wants to repackage it, they could just checkout this commit.
