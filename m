From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.CryptOpenSSLRandom: unbreak on aarch64-darwin
Date: Mon, 20 Mar 2023 12:42:21 +0000
Message-ID: <222011.c1476163889@nixpkgs.nixlore.dev>
In-Reply-To: <222011@nixpkgs.nixlore.dev>
References: <222011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222011#issuecomment-1476163889
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is reproducible on my machine:

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(weijiawang): `"darwin, home-manager, nixpkgs, nur-packages"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/weijiawang/.nix-defexpr/channels/nixpkgs`
```

Maybe macOS 13.3 makes a difference? I don't know.
