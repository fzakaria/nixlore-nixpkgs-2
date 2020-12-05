From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tarball: backport nixos-search's subsets for JSON generation
Date: Sat, 05 Dec 2020 03:02:45 +0000
Message-ID: <105857.c739113289@nixpkgs.nixlore.dev>
In-Reply-To: <105857@nixpkgs.nixlore.dev>
References: <105857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105857#issuecomment-739113289
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few questions:

* How was the list generated - I'm assuming by just looking for dontRecurseIntoAttrs in top-level/all-packages.nix - and can we add a comment indicating how to regenerate it if need be? (I guess that new packagesets like this aren't added particularly frequently)
* Does it matter if e.g. nodePackages and nodePackages_latest are both present (and emacs{26,27}Packages)? Do we need both (I assume yes because some packages might be disabled under older/newer versions of their respective runtime)?
