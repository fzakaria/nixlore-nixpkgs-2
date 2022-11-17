From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitea doesn't work for user other than `gitea`
Date: Thu, 17 Nov 2022 20:09:43 +0000
Message-ID: <201672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201672
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The deployment will fail due to a user not existing, because of this line: https://github.com/NixOS/nixpkgs/blob/814f8f3363cecee7cce314286846e4da5e92d689/nixos/modules/services/misc/gitea.nix#L605

### Additional context

This is the configuration I'm using: https://github.com/RyanGibb/nixos/blob/master/modules/services/gitea.nix

### Notify maintainers

@srhb @ma27

### Metadata

```console
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.75, NixOS, 22.11 (Raccoon), 22.11.20221031.d40fea9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(ryan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201672
