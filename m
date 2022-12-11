From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: whatsapp-for-linux blank screen when application starts
Date: Sun, 11 Dec 2022 10:05:08 +0000
Message-ID: <205613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205613
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When launching the application nothing is drawn on the screen, although resources are still downloaded

### Output from terminal
```console
~ took 2s ✦ ❯ nix-shell -p whatsapp-for-linux

~ via ❄️  impure (shell) ✦ ❯ whatsapp-for-linux
<13>Dec 11 09:56:01 whatsapp-for-linux[84137]: SettingMap: Key file does not have group “Network”, returning default value.
<13>Dec 11 09:56:01 whatsapp-for-linux[84137]: Could not determine the accessibility bus address
<13>Dec 11 09:56:01 whatsapp-for-linux[84137]: SettingMap: Key file does not have key “close_to_tray” in group “General”, returning default value.
<13>Dec 11 09:56:01 whatsapp-for-linux[84137]: SettingMap: Key file does not have key “start_in_tray” in group “General”, returning default value.
<13>Dec 11 09:56:01 whatsapp-for-linux[84137]: SettingMap: Key file does not have key “header_bar” in group “General”, returning default value.
<13>Dec 11 09:56:01 whatsapp-for-linux[84137]: SettingMap: Key file does not have key “start_in_tray” in group “General”, returning default value.
```
### Screenshots
![image](https://user-images.githubusercontent.com/24759037/206896545-d855f526-89e0-4340-b645-02f9d56c8179.png)
![image](https://user-images.githubusercontent.com/24759037/206897271-2aeae68a-8444-46ca-a9dc-6a1d806da230.png)

### Output from webconsole
```console
[Warning] Another connection wants to delete database 'wawc'. Closing db now to resume the delete request. (vendor1~app.58a51d93a250f83ab555.js, line 7)
[Warning] AES-CBC and AES-CTR do not provide authentication by default, and implementing it manually can result in minor, but serious mistakes. We recommended using authenticated encryption like AES-GCM to protect against chosen-ciphertext attacks. (app.77ee8aa7a4c593101105.js, line 53)
[Error] Failed to load resource: the server responded with a status of 404 (Not Found) (main.2a7dabd97264e1563996.js.map, line 0)
[Error] Failed to load resource: the server responded with a status of 404 (Not Found) (vendor1~app.58a51d93a250f83ab555.js.map, line 0)
[Error] Failed to load resource: the server responded with a status of 404 (Not Found) (app.77ee8aa7a4c593101105.js.map, line 0)
[Error] Failed to load resource: the server responded with a status of 404 (Not Found) (svg.c424f1608b13e0b295a5.js.map, line 0)
[Error] Failed to load resource: the server responded with a status of 404 (Not Found) (vendors~main.0a0120db6abbbff4bbbf.js.map, line 0)
[Error] Failed to load resource: the server responded with a status of 404 (Not Found) (runtime.e6018f3c1e255e8f4dc7.js.map, line 0)
> Selected Element
[Error] Failed to load resource: the server responded with a status of 404 (Not Found) (WAWebWorker.46590c12baab5efe4920.worker.js.map, line 0)
< <div class="landing-main">…</div>
[Warning] The resource https://web.whatsapp.com/binary-transparency-manifest-2.2245.9.json was preloaded using link preload but not used within a few seconds from the window's load event. Please make sure it wasn't preloaded for nothing.
```
### Notify maintainers
@wandersoncferreira

### Metadata
```console
~ ✦ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.80, NixOS, 22.11 (Raccoon), 22.11.466.596a8e828c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.11"`
 - channels(mathiassven): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205613
