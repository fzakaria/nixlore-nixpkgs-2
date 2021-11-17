From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: strange completion location breaks oh-my-zsh plugin
Date: Wed, 17 Nov 2021 14:12:08 +0000
Message-ID: <146393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146393
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
For some reason https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/admin/google-cloud-sdk/default.nix#L104 moves the zsh completion script from the usual location to a different one. There is no comment to explain this but what it does is break the gcloud plugin for oh-my-zsh.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add the gcloud plugin to oh-my-zsh
2. set `CLOUDSDK_HOME` to the gcloud home in the nix store
3. try to use autocompletion in zsh

### Expected behavior
gcloud completion works

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@janders223 

### Metadata
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.0.1, macOS 12.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixpkgs-21.11pre330734.5cb226a06c4"`
 - channels(davidsmith): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Maintainer information:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146393
