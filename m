From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Audacity on `unstable` is the alpha version
Date: Sat, 29 Oct 2022 09:30:00 +0000
Message-ID: <198439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198439
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Audacity on `unstable` is the `3.2.1-alpha` version. Every time I open it, I am warned people should not use this version.
I experienced miscellaneous bugs, freezes and crashes over the past months. I improved the situation by installing the version from `nixos-22.05` instead. It is also an alpha version, but while still sometimes freezes, overall behaves much better.

### Expected behavior
Even though the channel is called unstable, I believe this just means 'newest functioning version'. I think the version of audacity should be the one they recommend installing, namely [3.2.1]( as of writing).
### Notify maintainers

@lheckemann @veprbl

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.11 (Raccoon), 22.11pre421411.2001e2b31c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(miki): `"nixgl"`
 - channels(root): `"android-nixpkgs, nixos, stable-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198439
