From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Latte-dock clicking on items does nothing
Date: Thu, 26 Jan 2023 20:08:34 +0000
Message-ID: <212828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212828
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I click on any program in latte-dock, nothing happens. If I run `latte-dock -d` in a terminal, I get these warnings:
```
[Warning : 1:31:04.614614] - "file:///nix/store/041wmy35j2h9rchm50lqrqfrbl28v792-latte-dock-unstable-2022-09-06/share/plasma/plasmoids/org.kde.latte.plasmoid/contents/ui/task/TaskMouseArea.qml:194: TypeError: Property 'canPresentWindows' of object Backend(0x213e3f0) is not a function"
[Warning : 1:38:00.355355] - "file:///nix/store/041wmy35j2h9rchm50lqrqfrbl28v792-latte-dock-unstable-2022-09-06/share/plasma/plasmoids/org.kde.latte.plasmoid/contents/ui/task/TaskMouseArea.qml:194: TypeError: Type error"
[Warning : 1:39:04.055055] - "file:///nix/store/041wmy35j2h9rchm50lqrqfrbl28v792-latte-dock-unstable-2022-09-06/share/plasma/plasmoids/org.kde.latte.plasmoid/contents/ui/task/SubWindows.qml:55: ReferenceError: LegacyWinIdList is not defined"
```

### Notify maintainers
@ysndr @greydot 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.89, NixOS, 22.11 (Raccoon), 22.11.1777.cdead16a444`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212828
