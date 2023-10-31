From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Tue, 31 Oct 2023 05:18:56 +0000
Message-ID: <246115.c1786464121@nixpkgs.nixlore.dev>
In-Reply-To: <246115@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#issuecomment-1786464121
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` blames this merge for a regressed test:
https://hydra.nixos.org/build/239737533/nixlog/1/tail
Local command e.g.
```
nix build -f pkgs/top-level/release.nix tests.pkgs-lib.x86_64-linux
```

EDIT: this test-set blocks `nixpkgs-unstable` channel (but not others).
