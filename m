From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wezterm fails to build
Date: Wed, 31 Mar 2021 22:02:42 +0000
Message-ID: <118175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118175
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Evaluating the `wezterm` derivation fails as it looks for an inexistent `/wezterm` file.

**To Reproduce**
Run `nix-shell -p wezterm --run wezterm`

**Expected behavior**
`wezterm` is fetched from cache, starts successfully.

**Additional context**
Here is the tail of the output:
```
   Doc-tests tabout

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
installing
patchelf: getting info about '/wezterm': No such file or directory
builder for '/nix/store/hd2xgszfjyr3glrsl7jmagjdcg7qg2wa-wezterm-unstable-2020-11-22.drv' failed with exit code 1
error: build of '/nix/store/hd2xgszfjyr3glrsl7jmagjdcg7qg2wa-wezterm-unstable-2020-11-22.drv' failed
```

**Notify maintainers**
@steveeJ 

**Metadata**
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.106, NixOS, 21.05pre277486.f5e8bdd07d1 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(nicoo): `"home-manager"`
 - channels(root): `"nixos-21.05pre279456.04a2b269d89, nixpkgs-20.09pre239808.ddfa2216701"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- wezterm
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118175
