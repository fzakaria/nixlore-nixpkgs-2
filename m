From: "rubenmoor" <rubenmoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cygpath: command not found` when using `spaceship-prompt`
Date: Wed, 31 Mar 2021 14:35:50 +0000
Message-ID: <118146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118146
X-GitHub-Login: rubenmoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After installation of `spaceship-prompt` for `zsh` I get

```cygpath: command not found```

upon entering a directory that contains a git repo.

**To Reproduce**
1. ```environment.systemPackages = [ spaceship-prompt # ...```
2. ```programs.zsh.ohMyZsh.theme = "spaceship";
3. ```nixos-rebuild switch```
4. pen fresh terminal
5. enter some git repo: ```cd code/mygitproject/```

**Expected behavior**
See the spaceship prompt

**Additional context**

`spaceship-prompt` requires zsh >= 5.2, which is fine in the 20.09 channel

**Notify maintainers**
@nyanloutre 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.107, NixOS, 20.09.3676.7640739f71e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3676.7640739f71e, nixos-unstable-21.05pre279012.ad47284f8b0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: programs.zsh.ohMyZsh.theme
# a list of nixos modules affected by the problem
module: pkgs.spaceship-prompt
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118146
