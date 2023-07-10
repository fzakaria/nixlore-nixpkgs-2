From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kstars: ekos missing
Date: Mon, 10 Jul 2023 22:34:38 +0000
Message-ID: <242725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242725
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since nixos-23.05 kstars does not provide Ekos for telescope control via INDI anymore. In nixos-22.11 it is still present.

### Steps To Reproduce
Steps to reproduce the behavior:
`nix run nixpkgs/nixos-23.05#kstars` does not provide Ekos via "tools -> Ekos" anymore.
`nix run nixpkgs/nixos-22.11#kstars` does.

### Expected behavior
Ekos should be present and working

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
This seems to be a problem somewhat sensitive to how INDI was built: https://indilib.org/forum/ekos/9709-ekos-no-longer-appears-after-a-kstars-build-last-night.html
However, as far as I understand the INDI expressions in nixpkgs, everything required should be included?

### Notify maintainers

@TimPut
@hjones2199

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.37, NixOS, 23.05 (Stoat), 23.05.20230705.e111420`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242725
