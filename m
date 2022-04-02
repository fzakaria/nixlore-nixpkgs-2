From: "demokritos" <demokritos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome language & locale settings are not applied
Date: Sat, 02 Apr 2022 09:01:20 +0000
Message-ID: <166913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166913
X-GitHub-Login: demokritos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I changed gnome language settings and re-logged in, but language and locale didn't change.
It seems that locale keeps to `i18n.defaultLocale`. `locale` command in a terminal prints only with that default locale.

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `i18n.supportedLocales` to an array of multiple locales in `/etc/nixos/configuration.nix`
2. nixos-rebuild switch
3. change language to one of the supported locales in gnome settings
4. re-log in

### Expected behavior
Interface language should be changed

### Screenshots
![스크린샷, 2022-04-02 17-47-08](https://user-images.githubusercontent.com/3399860/161375273-44dc5051-b120-450d-9391-f92fde103b17.png)
Language setting is English, but the actual interface is in Korean.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.0-zen1, NixOS, 22.05 (Quokka), 22.05pre365028.710fed5a248`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - channels(esrevinu): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166913
