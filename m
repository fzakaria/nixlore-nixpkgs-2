From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apitrace doesn't work
Date: Sun, 23 Apr 2023 02:14:24 +0000
Message-ID: <227727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227727
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
apitrace either doesn't capture anything but manages to run the target executable (chrome), or does capture (only seen to work with glxgears), or the target executable crashes (xonotic, vivaldi).

I need to be able to use apitrace to report a bug on mesa, the maintainer told me that they can indeed use apitrace.

### Steps To Reproduce
Steps to reproduce the behavior:
1. try to use apitrace
2. it either doesnt work or works


### Expected behavior
It should work like on other distros
### Notify maintainers
@K900 is the last person to touch apitrace

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.9-zen1, NixOS, 23.05 (Stoat), 23.05pre473857.abe7316dd51`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(l911p): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227727
