From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-sdk: init at 5.21.4
Date: Sun, 16 May 2021 21:44:54 +0000
Message-ID: <123290.c841881834@nixpkgs.nixlore.dev>
In-Reply-To: <123290@nixpkgs.nixlore.dev>
References: <123290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123290#issuecomment-841881834
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123290` at ea8163f4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.plasma-sdk
- libsForQt514.plasma-sdk

  1 package built successfully:

- libsForQt5.plasma-sdk (libsForQt515.plasma-sdk ,plasma5Packages.plasma-sdk)

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`fdl12` is a deprecated license, please check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:95:17:
```
   |
95 |                 license = meta.license or license;
   |                 ^
```
