From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.FileMap: add perlPreHook for $LD override
Date: Wed, 10 Mar 2021 08:53:21 +0000
Message-ID: <115672.c795105810@nixpkgs.nixlore.dev>
In-Reply-To: <115672@nixpkgs.nixlore.dev>
References: <115672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115672#issuecomment-795105810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115672` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- perl532Packages.MojoliciousPluginStatus: log was empty

3 packages built:

- perl530Packages.FileMap
- perl530Packages.MojoliciousPluginStatus
- perl532Packages.FileMap

----
```
some substitutes for the outputs of derivation '/nix/store/yfmlb2alcihcja7nfmsd3g33l39xyi6z-perl5.32.1-Mojolicious-8.71.drv' failed (usually happens due to networking issues); try '--fallback' to build derivation from source
```
