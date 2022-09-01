From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SFTP deployment is boken in JetBrains IDEs on unstable (since 2022.2 versions)
Date: Thu, 01 Sep 2022 15:59:13 +0000
Message-ID: <189298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189298
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since the newest JetBrains updates in #186976, it seems like SFTP deployment is broken. I have tested it in PhpStorm and PyCharm and it occurs in both programs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start a JetBrains IDE (like PhpStorm)
2. Add a SFTP deployment (Tools --> Deployment --> Configurations)
3. Create an SSH configuration
4. Click on "Test Connection" in the SSH Configuration
5. The error "Connection to '[my-deployment-target]' failed. Connection failed" occurs.

### Expected behavior
The SSH connection should work

### Notify maintainers

Since the JetBrains packages have no maintainers, I will notify the person who opened the PR:
@GenericNerdyUsername

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[root@erza:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.63, NixOS, 22.11 (Raccoon), 22.11pre405311.97747d3209e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(netali): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189298
