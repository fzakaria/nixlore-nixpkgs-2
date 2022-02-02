From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git-annex auto completion problem in zsh: compgen not found
Date: Wed, 02 Feb 2022 18:43:33 +0000
Message-ID: <157882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157882
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I try to auto-complete filenames for `git-annex`, I got the following error: `compgen: command not found`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use `zsh`
2. Go to a git repo, type `git annex get `
3. Now press tab to trigger auto-completion

### Expected behavior

It should list of annexed files, instead of throwing out an error

### Additional context

`bash` works fine here. I think the main problem is `zsh` is trying to load the `bash` completion for `git annex`

My `zsh` config is defined at [here](https://github.com/yipengsun/nix-config/blob/master/local/profiles/zsh/default.nix)

### Notify maintainers

@peti 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.16, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - channels(root): `""`
 - nixpkgs: `/nix/store/j5dard0z8nvg3ihsiyv4hkg4105pn1d2-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157882
