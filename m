From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anki-bin: fatal runtime error when start with `QT_QPA_PLATFORMTHEME=qt5ct`
Date: Thu, 03 Aug 2023 14:32:47 +0000
Message-ID: <246960.c1664099938@nixpkgs.nixlore.dev>
In-Reply-To: <246960@nixpkgs.nixlore.dev>
References: <246960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246960#issuecomment-1664099938
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work fine for me :thinking: 

```
Anki starting...
Initial setup...
Running with temporary Qt5 compatibility shims.
Run with DISABLE_QT5_COMPAT=1 to confirm compatibility with Qt6.
Preparing to run...
Wayland support is disabled by default due to bugs:
https://github.com/ankitects/anki/issues/1767
You can force it on with an env var: ANKI_WAYLAND=1
Qt warning: In /nix/store/5074yaq8nx3nzg3ir1lvb4zsiwy1knyx-qt5ct-1.7/lib/qt-5.15.9/plugins/platformthemes/libqt5ct.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/5074yaq8nx3nzg3ir1lvb4zsiwy1knyx-qt5ct-1.7/lib/qt-5.15.9/plugins/styles/libqt5ct-style.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning:   OpenType support missing for "Fira Sans", script 15 
Starting main loop...
```
