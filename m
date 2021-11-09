From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma Wayland+Grid tiling+App menu in title bar+gtk app=App menu as a separate window
Date: Tue, 09 Nov 2021 23:23:10 +0000
Message-ID: <145274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145274
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Under plasma wayland with Grid-Tiling script and menu button in the title bar resultin the menu being treated as a new window.
Of note that it has the same problem also with bismuth https://github.com/Bismuth-Forge/bismuth

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install and enable Grid tiling or Bismuth
2. Add the app menu too the title bar
3. Run a plasma Wayland session
4. Click on the app menu on the title bar

### Expected behavior
App menu shows a menu under the button

### Screenshots
![image](https://user-images.githubusercontent.com/6931743/141020822-6bd97dc8-df15-43b8-adba-399f0fb4b113.png)

### Additional context
Both Bismuth and Grid tiling present the problem under Plamsa Wayland but not X11.

### Notify maintainers
@peterhoeg @jtojnar @Kranzes @ttuegel @nyanloutre
### Metadata

    system: "x86_64-linux"
    host os: Linux 5.10.77, NixOS, 21.11 (Porcupine)
    multi-user?: yes
    sandbox: yes
    version: nix-env (Nix) 2.4pre20211006_53e4794
    channels(root): "nixos-21.05.3801.83667ff60a8"
    nixpkgs: /nix/store/94hsmqk3nrx26yd46crlw5aygiya6pj4-source

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145274
