From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Wed, 03 Mar 2021 23:31:28 +0000
Message-ID: <98030.c790149683@nixpkgs.nixlore.dev>
In-Reply-To: <98030@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#issuecomment-790149683
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's where I'm confused.
The "wanted" doesn't match the sha I have listed, infact it's neither the src nor patch hashes.
If I set the patch hash to the "got" value nothing changes, it still lists the previous wanted and got hashes.
It seems the "wanted" is a derived hash?

Perhaps its how I'm trying to test it.
I'm using the following from a bash script
`eval 'nix-shell -E "with import <nixpkgs> {}; callPackage ./nixpkgs/pkgs/development/libraries/raylib/default.nix {}"'`
