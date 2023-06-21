From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 6.17.1 -> 6.21.0, signal-desktop-beta: 6.18.0-beta.2 -> 6.22.0-beta.3
Date: Wed, 21 Jun 2023 10:36:56 +0000
Message-ID: <238639.c1600598832@nixpkgs.nixlore.dev>
In-Reply-To: <238639@nixpkgs.nixlore.dev>
References: <238639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238639#issuecomment-1600598832
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teutat3s which version did you try it? I've tried to reproduce the 404 you mentioned and the URLs still work for me:

```shell
➜  nixpkgs git:(signal-fix-download-url) nix build .\#signal-desktop.src --rebuild -Lv; nix build .\#signal-desktop-beta.src --rebuild -Lv 
checking outputs of '/nix/store/9gvwzdp37x8y9flnh9lrfyvkyq937ncq-signal-desktop_6.21.0_amd64.deb.drv'...
signal-desktop_6.21.0_amd64.deb> trying https://updates.signal.org/desktop/apt/pool/s/signal-desktop/signal-desktop_6.21.0_amd64.deb
signal-desktop_6.21.0_amd64.deb>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
signal-desktop_6.21.0_amd64.deb>                                  Dload  Upload   Total   Spent    Left  Speed
signal-desktop_6.21.0_amd64.deb> 100  107M  100  107M    0     0  11.4M      0  0:00:09  0:00:09 --:--:-- 11.6M
checking outputs of '/nix/store/rfa267z5llab3yji00ff0xh2gpc85d75-signal-desktop-beta_6.22.0-beta.3_amd64.deb.drv'...
signal-desktop-beta_6.22.0-beta.3_amd64.deb> trying https://updates.signal.org/desktop/apt/pool/s/signal-desktop-beta/signal-desktop-beta_6.22.0-beta.3_amd64.deb
signal-desktop-beta_6.22.0-beta.3_amd64.deb>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
signal-desktop-beta_6.22.0-beta.3_amd64.deb>                                  Dload  Upload   Total   Spent    Left  Speed
signal-desktop-beta_6.22.0-beta.3_amd64.deb> 100  107M  100  107M    0     0   9.7M      0  0:00:11  0:00:11 --:--:-- 11.0M
```
