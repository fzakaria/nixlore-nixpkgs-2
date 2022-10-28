From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv on wayland shows broken cursor, like #181176
Date: Fri, 28 Oct 2022 02:27:53 +0000
Message-ID: <198192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198192
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
mpv on wayland (gnome, to be precise) shows a broken cursor just like telegram does on #181176 

### Steps To Reproduce
Steps to reproduce the behavior:
1. open mpv on gnome+wayland (might even happen on other wayland wms perhaps)
2. notice the mouse cursor is broken

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
![image](https://user-images.githubusercontent.com/78878262/198467638-ed4c0abe-fed3-46ed-a69f-c302011c987f.png)

In this image, the cursor appears properly, although it isn't the system cursor. But without the screenshot ui being used, only a small part of the tip of the cursor appears.

### Notify maintainers
@AndersonTorres @fpletz @globin @Ma27 @tadeokondrak 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.3-zen2, NixOS, 22.11 (Raccoon), 22.11pre420742.f994293d1eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(m911t): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198192
