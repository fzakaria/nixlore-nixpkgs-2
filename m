From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.CryptOpenSSLRandom: unbreak on aarch64-darwin
Date: Mon, 20 Mar 2023 12:33:12 +0000
Message-ID: <222011.c1476144433@nixpkgs.nixlore.dev>
In-Reply-To: <222011@nixpkgs.nixlore.dev>
References: <222011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222011#issuecomment-1476144433
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Interesting error](https://logs.nix.ci/?key=nixos/nixpkgs.222011&attempt_id=0375f192-bbe4-4007-bcac-4f15e5f03150), I'm unable to reproduce this.

 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.4.0, macOS 13.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(mark): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/86f0vh4ki95qjswnfwv7rwyd6h2bgdx1-source`
 
 Note: built & tested this myself using `NIX_CONFIG="sandbox = true"` and without previously.
