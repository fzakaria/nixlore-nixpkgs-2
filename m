From: "jupblb" <jupblb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim-remote: regression due to change in nixpkgs Python packaging
Date: Fri, 28 Oct 2022 13:45:45 +0000
Message-ID: <198281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198281
X-GitHub-Login: jupblb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Just build [neovim-remote](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/neovim/neovim-remote.nix).

### Build log
https://pastebin.com/xaR4rL2X

### Additional context
Add any other context about the problem here.

### Notify maintainers
@FRidh 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.14`
 - channels(jupblb): `"darwin, nixpkgs-22.11pre421626.f44ba1be526"`
 - nixpkgs: `/Users/jupblb/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198281
