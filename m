From: "tqwewe" <tqwewe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to change settings in kooha
Date: Tue, 02 May 2023 05:28:26 +0000
Message-ID: <229406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229406
X-GitHub-Login: tqwewe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing the kooha screen recorder, I cannot change any settings. When trying to change a setting, I get a warning in the terminal, and the setting does not update.

```console
(kooha:30633): dconf-WARNING **: 14:50:42.001: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
```

I tried both stable and unstable versions of kooha.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install kooha package
2. Run kooha
3. Go to settings, and try to change any setting

### Expected behavior
Settings should update.

### Notify maintainers
@austinbutler 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.106, NixOS, 22.11 (Raccoon), 22.11.20230407.0040164`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/store/40w1i37kf1s1ljj3a22ngi5b66bsd225-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229406
