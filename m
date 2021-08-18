From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] haskellPackages: ghc 8.10.4 -> 8.10.6
Date: Wed, 18 Aug 2021 08:23:45 +0000
Message-ID: <134317.c900920630@nixpkgs.nixlore.dev>
In-Reply-To: <134317@nixpkgs.nixlore.dev>
References: <134317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134317#issuecomment-900920630
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building haskell packages (I noticed it when building `gitit`), I'm seeing messages like these in the logs:

```
/nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: warning: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/crt1.o: unknown program property type 0xc00080
02 in .note.gnu.property section
```

It doesn't appear to affect the build or the final binary that is output.

Is this something that happened from the 8.10.6 update?
