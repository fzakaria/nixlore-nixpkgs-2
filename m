From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/modules/config/gtk/gtk-icon-cache:_do_not?= =?utf-8?q?_generate_icon_caches_=E2=80=A6?=
Date: Wed, 02 Nov 2022 18:10:20 +0000
Message-ID: <188467.r1165779182@nixpkgs.nixlore.dev>
In-Reply-To: <188467@nixpkgs.nixlore.dev>
References: <188467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188467#pullrequestreview-1165779182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is not working correct:

```
 ➜ ls -lah /run/current-system/sw/share/icons/
dr-xr-xr-x root root 4.0 KB Thu Jan  1 01:00:01 1970  .
dr-xr-xr-x root root 4.0 KB Thu Jan  1 01:00:01 1970  ..
lrwxrwxrwx root root  82 B  Thu Jan  1 01:00:01 1970  breeze ⇒ /nix/store/7sb9bi777xcakd29bvwq7ar5hzxrryj5-breeze-icons-5.99.0/share/icons/breeze
lrwxrwxrwx root root  87 B  Thu Jan  1 01:00:01 1970  breeze-dark ⇒ /nix/store/7sb9bi777xcakd29bvwq7ar5hzxrryj5-breeze-icons-5.99.0/share/icons/breeze-dark
lrwxrwxrwx root root  92 B  Thu Jan  1 01:00:01 1970  breeze_cursors ⇒ /nix/store/spmrd38hb5y5mjlfw3mpl2c4i6cjb5fy-breeze-qt5-5.26.2-bin/share/icons/breeze_cursors
lrwxrwxrwx root root  89 B  Thu Jan  1 01:00:01 1970  Breeze_Snow ⇒ /nix/store/spmrd38hb5y5mjlfw3mpl2c4i6cjb5fy-breeze-qt5-5.26.2-bin/share/icons/Breeze_Snow
dr-xr-xr-x root root 4.0 KB Thu Jan  1 01:00:01 1970  hicolor
lrwxrwxrwx root root  85 B  Thu Jan  1 01:00:01 1970  KDE_Classic ⇒ /nix/store/kqwsx9nc6c4yf197fr6g1si96c6mlr6h-oxygen-5.26.2-bin/share/icons/KDE_Classic
lrwxrwxrwx root root  86 B  Thu Jan  1 01:00:01 1970  Oxygen_Black ⇒ /nix/store/kqwsx9nc6c4yf197fr6g1si96c6mlr6h-oxygen-5.26.2-bin/share/icons/Oxygen_Black
lrwxrwxrwx root root  85 B  Thu Jan  1 01:00:01 1970  Oxygen_Blue ⇒ /nix/store/kqwsx9nc6c4yf197fr6g1si96c6mlr6h-oxygen-5.26.2-bin/share/icons/Oxygen_Blue
lrwxrwxrwx root root  86 B  Thu Jan  1 01:00:01 1970  Oxygen_White ⇒ /nix/store/kqwsx9nc6c4yf197fr6g1si96c6mlr6h-oxygen-5.26.2-bin/share/icons/Oxygen_White
lrwxrwxrwx root root  87 B  Thu Jan  1 01:00:01 1970  Oxygen_Yellow ⇒ /nix/store/kqwsx9nc6c4yf197fr6g1si96c6mlr6h-oxygen-5.26.2-bin/share/icons/Oxygen_Yellow
lrwxrwxrwx root root  85 B  Thu Jan  1 01:00:01 1970  Oxygen_Zion ⇒ /nix/store/kqwsx9nc6c4yf197fr6g1si96c6mlr6h-oxygen-5.26.2-bin/share/icons/Oxygen_Zion
```
