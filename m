From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode fails to download
Date: Wed, 08 Sep 2021 03:27:32 +0000
Message-ID: <137057.c914881360@nixpkgs.nixlore.dev>
In-Reply-To: <137057@nixpkgs.nixlore.dev>
References: <137057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137057#issuecomment-914881360
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not replicate this as it works for me 

```
NIXPKGS_ALLOW_UNFREE=1 nix-shell -p vscode                                                                                 10.8s
these 4 derivations will be built:
  /nix/store/8hlz8g1cbl3343hkzmg4bk14dxzbyc1d-code.desktop.drv
  /nix/store/bn7vkzpcw7j82zjyi560jq4lxd1f22sl-VSCode_1.57.1_linux-x64.tar.gz.drv
  /nix/store/l99bv6d90jdb1kx0c4zc8f0phwi4g2zq-code-url-handler.desktop.drv
  /nix/store/iq470pfipl5lf3js0vk9fsvlp3jx22is-vscode-1.57.1.drv
this path will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/p5lnl4zr45n7mf9kz9w8yz3rqh001b5c-bash-interactive-4.4-p23-dev
copying path '/nix/store/p5lnl4zr45n7mf9kz9w8yz3rqh001b5c-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
building '/nix/store/l99bv6d90jdb1kx0c4zc8f0phwi4g2zq-code-url-handler.desktop.drv'...
building '/nix/store/8hlz8g1cbl3343hkzmg4bk14dxzbyc1d-code.desktop.drv'...
building '/nix/store/bn7vkzpcw7j82zjyi560jq4lxd1f22sl-VSCode_1.57.1_linux-x64.tar.gz.drv'...
Running desktop-file validation
/nix/store/75ga2r8ipc9824gbp8j72ix50dba3n91-code-url-handler.desktop/share/applications/code-url-handler.desktop: hint: value "Utility;TextEditor;Development;IDE;" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
Running desktop-file validation
/nix/store/pjmzfbsmn7mby9jlb25w3p4zj3qypnz5-code.desktop/share/applications/code.desktop: hint: value "Utility;TextEditor;Development;IDE;" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu

trying https://update.code.visualstudio.com/1.57.1/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   134  100   134    0     0    196      0 --:--:-- --:--:-- --:--:--   196
100 99.9M  100 99.9M    0     0  60.4M      0  0:00:01  0:00:01 --:--:--  105M
building '/nix/store/iq470pfipl5lf3js0vk9fsvlp3jx22is-vscode-1.57.1.drv'...
unpacking sources
unpacking source archive /nix/store/s5qxc778427467j6dhy0wsf846hy1bj9-VSCode_1.57.1_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1623936436 of file VSCode-linux-x64/resources/app/node_modules.asar
patching sources
glibPreInstallPhase
installing
glibPreFixupPhase
giDiscoverSelf
gappsWrapperArgsHook
dropIconThemeCache
dropIconThemeCache
post-installation fixup
Wrapping program '/nix/store/mhrhq8k01sb066c6xnfwjkxq5x5b71cw-vscode-1.57.1/bin/code'
shrinking RPATHs of ELF executables and libraries in /nix/store/mhrhq8k01sb066c6xnfwjkxq5x5b71cw-vscode-1.57.1
shrinking /nix/store/mhrhq8k01sb066c6xnfwjkxq5x5b71cw-vscode-1.57.1/lib/vscode/libvk_swiftshader.so
shrinking /nix/store/mhrhq8k01sb066c6xnfwjkxq5x5b71cw-vscode-1.57.1/lib/vscode/swiftshader/libEGL.so
shrinking /nix/store/mhrhq8k01sb066c6xnfwjkxq5x5b71cw-vscode-1.57.1/lib/vscode/swiftshader/libGLESv2.so
shrinking /nix/store/mhrhq8k01sb066c6xnfwjkxq5x5b71cw-vscode-1.57.1/lib/vscode/libEGL.so
shrinking /nix/store/mhrhq8k01sb066c6xnfwjkxq5x5b71cw-vscode-1.57.1/lib/vscode/libffmpeg.so
shrinking /nix/store/mhrhq8k01sb066c6xnfwjkxq5x5b71cw-vscode-1.57.1/lib/vscode/code
shrinking /nix/store/mhrhq8k01sb066c6xnfwjkxq5x5b71cw-vscode-1.57.1/lib/vscode/libGLESv2.so
shrinking /nix/store/mhrhq8k01sb066c6xnfwjkxq5x5b71cw-vscode-1.57.1/lib/vscode/chrome-sandbox
shrinking /nix/store/mhrhq8k01sb066c6xnfwjkxq5x5b71cw-vscode-1.57.1/lib/vscode/libvulkan.so.1
shrinking /nix/store/mhrhq8k01sb066c6xnfwjkxq5x5b71cw-vscode-1.57.1/lib/vscode/resources/app/extensions/node_modules/esbuild/bin/esbuild
```
