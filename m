From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.memfd: mark supported on linux only
Date: Sat, 20 May 2023 11:24:18 +0000
Message-ID: <233003.c1555890981@nixpkgs.nixlore.dev>
In-Reply-To: <233003@nixpkgs.nixlore.dev>
References: <233003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233003#issuecomment-1555890981
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume I need to regenerate the list for this change, but I get:
```
Running hackage2nix to regenerate pkgs/development/haskell-modules/hackage-packages.nix …
hackage2nix: constraint doctest >=0.18 && <0.19 cannot be resolved in Hackage
This could be due the package being missing in the hackage directory
or the file system not being case sensitive.
```
Could someone more familiar with the system double-check, plase?
