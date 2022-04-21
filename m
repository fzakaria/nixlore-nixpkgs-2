From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issues with Markdown.pl (perlPackage.TextMarkdown)
Date: Thu, 21 Apr 2022 15:51:28 +0000
Message-ID: <169602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169602
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Need to use the `Markdown.pl` from `perlPackage.TextMarkdown` for a program I'm building, but when using it, I'm getting an error message on it. Not sure if I'm using it the correct way or not.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix-build -A perlPackage.TextMarkdown`
2. Run `./result/bin/Markdown.pl test.md > test.html`

### Expected behavior
No output on the console

### Screenshots
```
·> ./result/bin/Markdown.pl
/nix/store/hgl0ydlkgs6y6hx9h7k209shw3v7z77j-coreutils-9.0/bin/env: ‘perl -I/nix/store/xvacdngzsxn6hwnymncs8iv752aal4j0-perl-5.34.1/lib/perl5/site_perl -I/nix/store/l71nrkaw7w7na5k8fryg9mr09x01qviz-perl5.34.1-List-MoreUtils-0.430/lib/perl5/site_perl -I/nix’: No such file or directory
/nix/store/hgl0ydlkgs6y6hx9h7k209shw3v7z77j-coreutils-9.0/bin/env: use -[v]S to pass options in shebang lines
·> echo $?
127
```
### Additional context

### Notify maintainers

### Metadata
```console
·> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220411_f7276bc`
 - channels(root): `"nixos-21.11.334247.573095944e7"`
 - channels(bjorn): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169602
