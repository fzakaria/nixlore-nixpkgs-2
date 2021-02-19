From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 0.5.0 -> 0.6.0
Date: Fri, 19 Feb 2021 12:25:09 +0000
Message-ID: <113673.c782043649@nixpkgs.nixlore.dev>
In-Reply-To: <113673@nixpkgs.nixlore.dev>
References: <113673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113673#issuecomment-782043649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113673` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- nerdctl

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

nerdctl:

error: no-flags-array
`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/nerdctl/default.nix:25:3:
```
   |
25 |   buildFlagsArray = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md
