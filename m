From: "NopeNopeGuy" <NopeNopeGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Easyeffects gets forced sigkilled
Date: Sat, 22 Jul 2023 06:43:56 +0000
Message-ID: <244778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244778
X-GitHub-Login: NopeNopeGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Easyeffects
2. Launch it
3. See that it doesn't launch and instead gets killed 

### Expected behavior
The app was expected to launch properly but instead gets killed after a few seconds with no error

### Additional context
I do remember it crashing before it didn't start anymore, it happened when I turn off the speech recognition thing or something along that line. See the log here: https://pastebin.com/raw/b0ajLe8M

### Notify maintainers

@redshifttt 
@wegank 

### Metadata

```console
anonimized@nixos ~ [1]> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.05 (Stoat), 23.05.1852.510d721ce09`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244778
