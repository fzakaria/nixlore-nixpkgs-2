From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build -A pkgsMusl.coreutils fails (syntax error in configure)
Date: Thu, 07 Jan 2021 13:31:01 +0000
Message-ID: <108661.c756117803@nixpkgs.nixlore.dev>
In-Reply-To: <108661@nixpkgs.nixlore.dev>
References: <108661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108661#issuecomment-756117803
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its unclear what patch is meant here:
```
    ++ optionals stdenv.hostPlatform.isMusl [ autoreconfHook bison ];   # due to patch
```
Maybe that line can be dropped?
