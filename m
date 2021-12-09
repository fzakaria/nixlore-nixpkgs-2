From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option returns the wrong values.
Date: Thu, 09 Dec 2021 17:38:08 +0000
Message-ID: <149891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149891
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
For example: ``cat /etc/hostname`` gives the correct hostname, but ``nixos-option networking.hostName`` returns the hostname of another config of this machine.

### Steps To Reproduce
I'm not sure how to reproduce this.

### Additional context
I run a kind of dual boot system; one config is focused on battery life, the other on real-time audio.
The wrong values (hostname is just one example), come from the other config.

### Notify maintainers
@chkno  

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.21, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(bart): `""`
 - channels(root): `"nixos-22.05pre336298.bc5d68306b4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149891
