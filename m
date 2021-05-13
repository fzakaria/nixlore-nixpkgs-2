From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: fix empty buttons
Date: Thu, 13 May 2021 17:42:27 +0000
Message-ID: <122859.c840719913@nixpkgs.nixlore.dev>
In-Reply-To: <122859@nixpkgs.nixlore.dev>
References: <122859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122859#issuecomment-840719913
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122859` at 223d3c0c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libsForQt512.kdeconnect-kde

  2 packages built successfully:

- libsForQt5.kdeconnect-kde (libsForQt515.kdeconnect-kde ,plasma5Packages.kdeconnect-kde)
- libsForQt514.kdeconnect-kde

--------

Result of `nixpkgs-review pr 122859` at 223d3c0c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libsForQt512.kdeconnect-kde

  2 packages built successfully:

- libsForQt5.kdeconnect-kde (libsForQt515.kdeconnect-kde ,plasma5Packages.kdeconnect-kde)
- libsForQt514.kdeconnect-kde

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/kde/kdeconnect-kde.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kdeconnect-kde.nix:64:5:
```
   |
64 |     license = with licenses; [ gpl2 ];
   |     ^
```
