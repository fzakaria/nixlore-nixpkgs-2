From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update haskellPackages
Date: Sun, 09 May 2021 14:46:44 +0000
Message-ID: <122286.c835821087@nixpkgs.nixlore.dev>
In-Reply-To: <122286@nixpkgs.nixlore.dev>
References: <122286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122286#issuecomment-835821087
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be honest the correct way forward is to patch cabal2nix to emit lib.licenses.unfree instead of unknown

This seems like a completely reasonable thing to do.

I guess it would be great if we could report them upstream (or add new licenses to Nixpkgs), but that is quite a lot of annoying work.
