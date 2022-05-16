From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install KDE global themes
Date: Mon, 16 May 2022 23:24:50 +0000
Message-ID: <106602.c1128234245@nixpkgs.nixlore.dev>
In-Reply-To: <106602@nixpkgs.nixlore.dev>
References: <106602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106602#issuecomment-1128234245
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Why does KDE try to write into the Nix store?

On other distros the user won't have write access to the global themes directory and KDE should fallback to `~/.local`.  But it's not doing that on NixOS.  Does it have something to do with the way we package it?
