From: "doubleddav" <doubleddav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome light shell themes green text
Date: Tue, 24 Nov 2020 01:27:19 +0000
Message-ID: <104731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104731
X-GitHub-Login: doubleddav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using the Arc-menu Gnome Extension (gnomeExtensions.arc-menu) and a light shell theme, the menu text is always bright green and unreadable. Also affects other elements as well

**To Reproduce**
Steps to reproduce the behavior:
1. Install any light coloured theme
2. Open gnome-tweaks
3. Select any light shell theme under the "Appearance" tab
4. Right click on desktop and look at appearance of menu

**Expected behavior**
Arc-menu and shell should follow light theme colours, including text

**Screenshots**
![menu](https://user-images.githubusercontent.com/26053051/100034443-4a13b900-2e50-11eb-9bca-657c6d2c1671.png)



**Additional context**
With some testing I have found this same behaviour happens with any channel, with all available versions of Arc-menu, with ANY light coloured theme

As a side point it might be good to upgrade this package to the new maintained version - Arcmenu (https://gitlab.com/arcmenu/ArcMenu)

**Notify maintainers**
@dkabot 


**Metadata**
these paths will be fetched (0.34 MiB download, 1.58 MiB unpacked):
  /nix/store/71n1xcigc00w3z7yc836jqcx9cb2dys8-patchelf-0.9
  /nix/store/d43v6bx7r6fcaq3fbbfd5mwh1f5s7rmg-bash-interactive-4.4-p23-dev
  /nix/store/dp6y0n9cba79wwc54n1brg7xbjsq5hka-gnumake-4.2.1
  /nix/store/sm7kk5n84vaisqvhk1yfsjqls50j8s0m-stdenv-linux
copying path '/nix/store/d43v6bx7r6fcaq3fbbfd5mwh1f5s7rmg-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dp6y0n9cba79wwc54n1brg7xbjsq5hka-gnumake-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/71n1xcigc00w3z7yc836jqcx9cb2dys8-patchelf-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/sm7kk5n84vaisqvhk1yfsjqls50j8s0m-stdenv-linux' from 'https://cache.nixos.org'...
-: command not found

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104731
