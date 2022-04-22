From: "samhh" <samhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run test with raw-strings-qq - GHC 8.10.7, nixpkgs unstable
Date: Fri, 22 Apr 2022 15:42:14 +0000
Message-ID: <169332.c1106637476@nixpkgs.nixlore.dev>
In-Reply-To: <169332@nixpkgs.nixlore.dev>
References: <169332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169332#issuecomment-1106637476
X-GitHub-Login: samhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try `rm -rf ~/.cabal` and then `cabal update` again after jumping into the `nix-shell`?

Success! :star2: 

I did try to remove the specific problem dependency in there before but I guess I missed something important.
