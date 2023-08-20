From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo: 3.4.8 -> 3.4.10
Date: Sun, 20 Aug 2023 18:45:22 +0000
Message-ID: <250119.r1585949083@nixpkgs.nixlore.dev>
In-Reply-To: <250119@nixpkgs.nixlore.dev>
References: <250119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250119#pullrequestreview-1585949083
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 250119` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- argo

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

argo:

got build log for '/nix/store/sz7yjyxffapn34gln0s12mi47yn4ss4f-argo-3.4.10' from 'daemon'
When evaluating attribute ‘argo’:
warning: unused-argument
Unused argument: `buildGoPackage`.
Near pkgs/applications/networking/cluster/argo/default.nix:4:3:
```
  |
4 | , buildGoPackage
  |   ^
```

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
