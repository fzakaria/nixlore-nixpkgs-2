From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki-bin: init at 2.1.36
Date: Mon, 14 Dec 2020 00:05:55 +0000
Message-ID: <106638.c744093431@nixpkgs.nixlore.dev>
In-Reply-To: <106638@nixpkgs.nixlore.dev>
References: <106638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106638#issuecomment-744093431
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on Wayland. Nixpkgs's current `anki` runs fine but this anki-bin does not :-/

```console
$ nix shell github:Atemu/nixpkgs/anki-bin#anki-bin
[1/4/14 built, 1/401/412 copied (1506.8/1601.8 MiB), 347.7/369.2 MiB DL] building anki-bin-2.1.36 (unpackPhase): unpacking source archive /nix/store/5j3x9glzx5f11cmmb6zy8288ddda
$ anki 
Qt warning: Failed to load client buffer integration: "wayland-egl" 
Qt warning: Available client buffer integrations: () 
mpv not found, reverting to mplayer
Qt warning: No shell integration named "xdg-shell" found 
Qt warning: No shell integration named "xdg-shell-v6" found 
Qt warning: No shell integration named "wl-shell" found 
Qt warning: No shell integration named "ivi-shell" found 
Qt warning: Loading shell integration failed. 
Qt warning: Attempted to load the following shells ("xdg-shell", "xdg-shell-v6", "wl-shell", "ivi-shell") 
Qt warning: Wayland does not support QWindow::requestActivate() 
```
