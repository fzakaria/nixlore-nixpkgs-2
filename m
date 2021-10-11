From: "lapp0" <lapp0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/maintainers/option-usages.nix example command results in no output
Date: Mon, 11 Oct 2021 16:29:54 +0000
Message-ID: <141268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141268
X-GitHub-Login: lapp0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`option-usages.nix` [example command](https://github.com/NixOS/nixpkgs/blob/master/nixos/maintainers/option-usages.nix#L12) results in no output.

### Steps To Reproduce
Steps to reproduce the behavior:
1. get `nixpkgs` path from `NIX_PATH`
2. run command linked above, for my path it's: `nix-instantiate /etc/nixos/nixpkgs/nixos/maintainers/option-usages.nix --argstr testOption service.xserver.enable -A txtContent --eval`
3. observe that output is `""`

### Expected behavior
I expect output other than an empty string.

### Notify maintainers
N/A

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

``` 
- system: `"x86_64-linux"`
 - host os: `Linux 5.10.67, NixOS, 21.05.git.fd8a7fd07da (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210922_bcd73eb`
 - channels(andrew): `"home-manager-21.05, nixos-20.09.4404.a13824fe5e3"`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141268
