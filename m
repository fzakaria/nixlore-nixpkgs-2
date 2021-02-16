From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-autoar: 0.2.4 -> 0.3.0
Date: Tue, 16 Feb 2021 18:27:13 +0000
Message-ID: <113326.c780031922@nixpkgs.nixlore.dev>
In-Reply-To: <113326@nixpkgs.nixlore.dev>
References: <113326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113326#issuecomment-780031922
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113326` at 6bcda1c9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages built:

- adapta-gtk-theme <https://gist.github.com/f766ec1557cfc708efc05f9e94ed5938>
- chrome-gnome-shell <https://gist.github.com/6fd4a5b873490245bd8916f5f1074461>
- gnome-recipes <https://gist.github.com/f5f9367866737680e07dee6a1420aa64>
- gnome3.file-roller <https://gist.github.com/4c8f0426797c8b39a5b7bc507714b541>
- gnome3.gnome-autoar <https://gist.github.com/ececd5e00b59e99e41295de83a81594f>
- gnome3.gnome-control-center <https://gist.github.com/542a829748a9f7a4067466e7828ae5f7> (gnome3.gnome_control_center)
- gnome3.gnome-session <https://gist.github.com/7529d98573d24d236faf2abd0a5ef909> (gnome3.gnome_session)
- gnome3.gnome-shell <https://gist.github.com/604d64d29bad8a26d4eb6c5734661c73> (gnome3.gnome_shell)
- gnome3.gnome-terminal <https://gist.github.com/35286ed404aa5a463fbfdbe0044e9867> (gnome3.gnome_terminal)
- gnome3.gnome-tweaks <https://gist.github.com/da863d08c21df95c20d8d7c987a9ce72> (gnome3.gnome-tweak-tool)
- gnome3.gnome-user-share <https://gist.github.com/74c58a9b2833d218854ab8ea9280fd39>
- gnome3.nautilus <https://gist.github.com/bf27094c6d64aeae98bcca6da6a3a5b7>
- gnome3.nautilus-python <https://gist.github.com/14764e0ad8fda5b98b7d91fb4bb537b2>
- gnome3.pomodoro <https://gist.github.com/9f979e22d41f8fac1844f8371ee1cfc4>
- gnomeExtensions.easyScreenCast <https://gist.github.com/30c0f29f250f136c2a5145eff1f184be>
- gnomeExtensions.gsconnect <https://gist.github.com/2167ceab3f97f51e51faf805d2e5fe38>
- pantheon.elementary-session-settings <https://gist.github.com/58aab1132ede423f440f843c01eefaaf>
- pantheon.extra-elementary-contracts <https://gist.github.com/9d5ab8e2f9d11d9981c5f6a44a6fa123>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/misc/gnome-autoar/default.nix:45:5:
```
   |
45 |     license = licenses.lgpl21;
   |     ^
```
