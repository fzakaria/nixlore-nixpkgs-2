From: "rickytower" <rickytower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XFCE - Minimizing Firefox main window causes Picture-in-Picture to disappear
Date: Thu, 29 Sep 2022 11:54:29 +0000
Message-ID: <193510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193510
X-GitHub-Login: rickytower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This bug is related to Mozilla Firefox 105.0.1 on xfce 4.16. 
 I click on this icon (circled in red below, in the image)
![picture-in-picture](https://user-images.githubusercontent.com/33136381/193023684-4bc350c6-badf-4f46-88e6-6e72678002ed.png)

to activate the picture-in-picture mode as below.
![immagine](https://user-images.githubusercontent.com/33136381/193023853-9d1f934d-de89-4017-9b25-382e9314fa16.png)


It works well except when I minimize the Firefox main window (where I activated the picture-in-picture mode) that minimizes also the picture-in-picture window. 
This bug is reported also here: https://gitlab.xfce.org/xfce/xfwm4/-/issues/525

### Steps To Reproduce
Steps to reproduce the behavior:
1. watch a video from YouTube (for example)
2. click on the button picture-in-picture
3. minimize Firefox window

### Expected behavior
When I minimize Firefox main window, the picture-in-picture window should remain visible as before minimizing.
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[nix-shell:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.70, NixOS, 22.05 (Quokka), 22.05.3328.0c97cb06a5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193510
