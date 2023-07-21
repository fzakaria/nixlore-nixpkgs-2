From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't start VMs using UTM on aarch64-darwin
Date: Fri, 21 Jul 2023 13:23:48 +0000
Message-ID: <244663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244663
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to start a VM on mac, it just fails


### Steps To Reproduce
Steps to reproduce the behavior:
1. Install utm using home-manager (might also have the same
2. open UTM
3. Create a new linux VM with 4096 memory, 
4. Attach ubuntu 18.04 x86_64 ISO
5. Start VM

### Expected behavior

The VM should boot up.

### Screenshots

Config
![image](https://github.com/NixOS/nixpkgs/assets/132582212/329f037d-1e60-43d8-947d-3956f9c51a59)


Error
![image](https://github.com/NixOS/nixpkgs/assets/132582212/f6895f21-3666-47f9-af3a-9f0804885bf0)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@rrbutani

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"aarch64-darwin"`
- host os: `Darwin 22.5.0, macOS 13.4`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.16.1`
- channels(root): `"nixpkgs"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244663
