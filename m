From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE's Mouse Settings Lost in unstable-small
Date: Tue, 14 Sep 2021 19:38:08 +0000
Message-ID: <132890.c919457370@nixpkgs.nixlore.dev>
In-Reply-To: <132890@nixpkgs.nixlore.dev>
References: <132890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132890#issuecomment-919457370
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arch package has kcm_mouse.so but we dont https://archlinux.org/packages/extra/x86_64/plasma-desktop/files/
```
 nix-locate --top-level "plugins/kcm_keyboard.so"
plasma-desktop.out                              519,136 x /nix/store/93l1xk2wcvjcwp5rhryl0dxhsfnminm1-plasma-desktop-5.22.4/lib/qt-5.15.2/plugins/kcm_keyboard.so
 nix-locate --top-level "plugins/kcm_mouse.so"
 nix-locate --top-level "plugins/kcm_clock.so"
plasma-desktop.out                              147,400 x /nix/store/93l1xk2wcvjcwp5rhryl0dxhsfnminm1-plasma-desktop-5.22.4/lib/qt-5.15.2/plugins/kcm_clock.so
```
