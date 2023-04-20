From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook fixes
Date: Thu, 20 Apr 2023 09:35:00 +0000
Message-ID: <227005.rc1172335343@nixpkgs.nixlore.dev>
In-Reply-To: <227005.patch.50d922a5aeaf@nixpkgs.nixlore.dev>
References: <227005@nixpkgs.nixlore.dev> <227005.patch.50d922a5aeaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227005#discussion_r1172335343
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/texmaker/default.nix b/pkgs/applications/editors/texmaker/default.nix

texmaker and spectacle both need double wrap fix

qt mkDerivation is adding wrapQt

```
nix-repl> texmaker.nativeBuildInputs
[ «derivation /nix/store/5l92g2q5ymaii3pz7s36y88madg6rs54-pkg-config-wrapper-0.29.2.drv» «derivation /nix/store/s27nw99313gbwh0dpxvl549aj56ani2p-poppler-qt5-23.02.0.drv» «derivation /nix/store/w39gpnn1swnil2jll4k2k6v9l1gsngh5-qmake-hook.drv» «derivation /nix/store/77i8vv3r7y76q7cxz3zgbd1h22s3xgpd-wrap-qt5-apps-hook.drv» ]
```
