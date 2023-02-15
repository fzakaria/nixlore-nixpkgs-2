From: "colin-heffernan" <colin-heffernan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MuseScore: "Muse Sampler library is not found"
Date: Wed, 15 Feb 2023 07:27:28 +0000
Message-ID: <216448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216448
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
MuseScore's sampler library can't be found/

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open MuseScore
2. On the top bar, select Diagnostic > Muse Sampler > Check Muse Sampler
3. You should get a popup reading the quote in the issue name, "Muse Sampler library is not found"

### Expected behavior
MuseScore can find the sampler library/

### Additional context
I'm trying to install MuseSounds, but they don't work without Muse Sampler.

### Notify maintainers
@vandenoever @turion @doronbehar 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/cggz3bg1xhx1sfhs5bnq6j7b2jpcdi1d-nix-info
copying path '/nix/store/cggz3bg1xhx1sfhs5bnq6j7b2jpcdi1d-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.92, NixOS, 23.05 (Stoat), 23.05.20230209.724bfc0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - channels(obsi): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216448
