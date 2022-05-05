From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Some_applications_(blender,_zoom,_bespoke=E2=80=A6)_have_a_part?= =?utf-8?q?_of_the_screen_that_is_not_refreshing?=
Date: Thu, 05 May 2022 19:32:34 +0000
Message-ID: <171702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171702
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since I upgraded my system (commit `1ffba9f2f68`, using X11) I have sometimes (maybe like once every few days) an application that only refreshes a rectangular part of the screen (sometimes, like in zoom, nothing appears to be refreshed at all). The rest of the screen is typically either frozen, or in a loop that plays very quickly what was played in the last .3 seconds.

Note that when I change the window, the system refreshes once when I change the window and freezes again. The refreshing part move sometimes when I change the window.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Upgrade to `1ffba9f2f68`, (Kde plasma installed)
2. Use blender, zoom, Bespokesynth for some time
3. At some point you may experience the bug.

### Screenshots

Blender: The frozen part is on the left part of the screen (also on the right, not included in the screenshot)

![image](https://user-images.githubusercontent.com/2164118/167011293-e7dbd3c9-753b-4f00-bbee-874c3271f279.png)

![image](https://user-images.githubusercontent.com/2164118/167013009-2c1a3e21-91ac-4790-b054-8a78cefe0b96.png)


Bespokesynth (initially reported here https://github.com/BespokeSynth/BespokeSynth/issues/833):
![image](https://user-images.githubusercontent.com/2164118/167011500-4cf00989-177a-4408-8b03-02e7a8ee6d3b.png)

I also have some videos for zoom where the loop is clearly visible, but it includes private data so I guess I won't post it.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220411_f7276bc`
 - channels(leo): `"home-manager, local-nixos-unstable, local-nixpkgs-unstable, nixgl, nixos-20-03-20.03, nixos-unstable, test"`
 - channels(root): `"nixos-21.11pre325514.a4bf4434570"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171702
