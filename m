From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Fix cross compilation of derivations defined in NixOS via pkgs
Date: Sun, 11 Sep 2022 05:28:27 +0000
Message-ID: <190358.c1242890466@nixpkgs.nixlore.dev>
In-Reply-To: <190358@nixpkgs.nixlore.dev>
References: <190358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190358#issuecomment-1242890466
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Existing code will not break with this PR. Your PR is compatible with this PR. If you want, you can do a cleanup in one line
from
```nix
nativeBuildInputs = [ pkgs.buildPackages.vector ];
```

to
```nix
nativeBuildInputs = [ pkgs.vector ];
```

This PR allows you to write derivations as you do it for nixpkgs.
