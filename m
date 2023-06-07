From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unityhub on unstable(3.4.2) can't open Unity Editor 2019.4.39f1
Date: Wed, 07 Jun 2023 01:31:33 +0000
Message-ID: <236381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236381
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Unity Hub can't create or open a project using Unity Editor 2019.4.39f1.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Be on nixos 23.05
2. Install unityhub (3.4.2)
3. Have unityhub open, go to the [unity editor download archieves](https://unity.com/releases/editor/archive) and press the "Unity Hub" button for the  2019.4.39f1 version.
4. Install the editor without any additional component.
5. Try to create a new project, or open a project that is already for 2019.4.39f1.

### Expected behavior
It was expected that the editor would open the project.

### Screenshots
Screenshot of the editor failing silently to create a new project.

![Screenshot_20230606_222142](https://github.com/NixOS/nixpkgs/assets/58634087/ab7669f9-bec7-426b-856b-d89a381e2b3f)

Screenshot of trying to re-open the new "ghost project".

![Screenshot_20230606_222417](https://github.com/NixOS/nixpkgs/assets/58634087/11061589-0cc0-4599-8ca4-f29dfd74828f)

### Additional context
If you try to create a new project, it will hang and then silently fail, creating a "ghost project", as seen on the screenshots.
And if you try to open a previously created project, it will hang and then silently fail.
### Notify maintainers

@tesq0
@huantianad
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.20230605.70f7275`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(locochoco): `""`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236381
