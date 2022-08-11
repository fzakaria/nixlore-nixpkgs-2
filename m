From: "Olliroxx" <Olliroxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord-canary fails to open links
Date: Thu, 11 Aug 2022 12:53:30 +0000
Message-ID: <186101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186101
X-GitHub-Login: Olliroxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If you open a link, instead of a web browser opening a pop appears, saying "Failed to execute default Web Browser" with the subtext "Input/output error."

### Steps To Reproduce
Steps to reproduce the behavior:
1. launch discord
2. click link
3. pop up

### Expected behavior
Clicking links opens web browser

### Screenshots
![image](https://user-images.githubusercontent.com/30016630/184136401-6e3bcaef-8f83-42a7-96b1-1e273d5a2eb8.png)

### Additional context
I believe this also occurred in stable, but the current version is out of date and can't be launched. I haven't tested `discord-ptb`

I'm using xfce

### Notify maintainers
@ldesgoui @MP2E @devins2518 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0, NixOS, 22.11 (Raccoon), 22.11.20220804.5f9b871`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186101
