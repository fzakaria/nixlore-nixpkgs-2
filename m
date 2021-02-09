From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dust3d: init at 1.0.0-rc.6
Date: Tue, 09 Feb 2021 00:28:06 +0000
Message-ID: <98802.c775560494@nixpkgs.nixlore.dev>
In-Reply-To: <98802@nixpkgs.nixlore.dev>
References: <98802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98802#issuecomment-775560494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 98802` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- dust3d

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

dust3d:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'Exec=AppRun' doesn't match anything in file '/nix/store/zkk271aws8npg0klpj00bsvgq1igwsqy-dust3d-1.0.0-rc.6/share/applications/dust3d.desktop'
```
Please check the offending substituteInPlace for typos or changes in source.
