From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new-session-manager: init at 1.4.0
Date: Thu, 31 Dec 2020 07:45:40 +0000
Message-ID: <107997.c752878668@nixpkgs.nixlore.dev>
In-Reply-To: <107997@nixpkgs.nixlore.dev>
References: <107997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107997#issuecomment-752878668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review. If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 107997` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- new-session-manager

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

new-session-manager.log:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/new-session-manager/default.nix:24:5:
```
   |
24 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
