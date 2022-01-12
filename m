From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncmpcpp fails to display non latin symbols
Date: Wed, 12 Jan 2022 00:53:38 +0000
Message-ID: <154690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154690
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
ncmpcpp fails to display (at least) Japanese and Cyrillic characters in song titles or file names.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a non-latin script character in a song title
2. It doesn't display properly

### Expected behavior
It should display the characters correctly

### Screenshots
Left is a system-wide ncmpcpp installed with pacman, displaying the correct behavior. Right is the broken nix version

![image](https://user-images.githubusercontent.com/4983935/149044097-2846564b-24b7-4a4e-89d6-8df3e9bddc8a.png)
![image](https://user-images.githubusercontent.com/4983935/149044343-22bbe8bb-01ae-4db8-b45e-0519d0d2c3cc.png)
![image](https://user-images.githubusercontent.com/4983935/149044504-f3f1e5f1-3902-4644-9c6b-6b2ea9d78601.png)


### Additional context
I am running nix on Arch linux.

### Notify maintainers
@jfrankenau @k0ral  @lovek323 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.12-arch1-1, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixgl, nixpkgs-22.05pre344883.27d2fe1e69d"`
 - channels(jamie): `"nixpkgs-21.11pre329302.d14ae62671f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154690
