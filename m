From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE chromium based systems cannot attach files after sleep - report empty files everywhere
Date: Fri, 18 Mar 2022 07:53:16 +0000
Message-ID: <164685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164685
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Using KDE Plasma. When using chromium, chrome, brave or signal I experience the following behaviour:
After sleep, I cannot anylonger attach files, however get everywhere the information that the files would be empty (which they are not).

On Firefox everything still works.

The key distinction seems to be that firefox uses another file-picker (looks more bare-bones) while chromium based systems use the file-picker which looks more like dolphin.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install brave on kde plasma
1. Have a fresh restart of your system
1. open brave
1. go to somewhere where you can upload a file (e.g. on wetransfer.com)
1. check that you can attach files
1. press sleep
1. awake the system
1. try again to upload the same file - it is zero size now

### Expected behavior
I would so lovely if file attachment just works

### Screenshots
outlook error
![image](https://user-images.githubusercontent.com/4255480/158958907-86fdf3fd-8ffb-4a59-b895-c3fe421c4d19.png)


### Notify maintainers
@ttuegel it seems it has something todo with KDE file pickers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 5.16.10, NixOS, 21.11 (Porcupine)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.16`
- channels(root): `"nixos-21.11.336538.64fc73bd74f, nixos-unstable-22.05pre342264.5b091d4fbe3"`
- channels(MYUSERNAME_PLEASE_DONT_RECOMMEND_RUNNING_THINGS_WHICH_REVEAL_PRIVATE_INFORMATION): `"nixos-21.05.1226.f77036342e2"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164685
