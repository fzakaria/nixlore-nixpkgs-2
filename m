From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Android-studio can't sign in by google to sync user setting
Date: Tue, 30 May 2023 20:47:51 +0000
Message-ID: <235059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235059
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `android-studio`  to `home.packages` or `environment.systemPackages`
2. nixos-build switch to install android-studio
3. open android-studio and open one project
4. click the right-top button to sign to Google
5. it will open a dialog show `please sign in via the opened browser`
6. and nothing happened

### Expected behavior
android-studio can open the default browser and success to sign in google.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/1270490/ee208d67-9ee2-4597-af2c-432682101a83)

### Additional context
Add any other context about the problem here.

### Notify maintainers
@alapshin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.4-zen1, NixOS, 23.11 (Tapir), 23.11.20230529.5e871d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(yswtrue): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235059
