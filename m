From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-mozc-2.23.2815.102 fails to build on current unstable
Date: Sat, 08 Aug 2020 10:44:34 +0000
Message-ID: <94782.c670867304@nixpkgs.nixlore.dev>
In-Reply-To: <94782@nixpkgs.nixlore.dev>
References: <94782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94782#issuecomment-670867304
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

likewsie fcitx-mozc stopped working. Seems like there is this fork https://github.com/fcitx/mozc of google-mozc with more recent commits but changing upstream would require more changes:
```
Package Fcitx5Core was not found in the pkg-config search path.
Perhaps you should add the directory containing `Fcitx5Core.pc'
to the PKG_CONFIG_PATH environment variable
No package 'Fcitx5Core' found
Package Fcitx5Config was not found in the pkg-config search path.
Perhaps you should add the directory containing `Fcitx5Config.pc'
to the PKG_CONFIG_PATH environment variable
No package 'Fcitx5Config' found
Package Fcitx5Utils was not found in the pkg-config search path.
Perhaps you should add the directory containing `Fcitx5Utils.pc'
to the PKG_CONFIG_PATH environment variable
No package 'Fcitx5Utils' found
Package Fcitx5Module was not found in the pkg-config search path.
Perhaps you should add the directory containing `Fcitx5Module.pc'
to the PKG_CONFIG_PATH environment variable
No package 'Fcitx5Module' found
```
