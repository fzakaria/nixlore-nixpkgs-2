From: "elzorrorebelde" <elzorrorebelde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Notion app use incorrect font to display text
Date: Tue, 28 Feb 2023 03:30:54 +0000
Message-ID: <218733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218733
X-GitHub-Login: elzorrorebelde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
notion-app-enhanced displays incorrect font for the text.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install notion-app-enhanced with `nix-env -iA nixpkgs.notion-app-enhanced`
2. open `notion-app-enhanced`

### Expected behavior
Clearly read whatever text the app presents

### Screenshots
![imagen](https://user-images.githubusercontent.com/1055216/221746080-09e58ba8-bbc2-43ed-8166-75cf212a8ea9.png)

### Notify maintainers

@sei40kr 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
bash: warning: setlocale: LC_ALL: cannot change locale (es_CR.UTF-8)
/nix/store/pj1hnyxhcsw1krmhnbb9rjvqssbzliw8-bash-5.2-p15/bin/bash: warning: setlocale: LC_ALL: cannot change locale (es_CR.UTF-8)
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.1-arch1-1, EndeavourOS, noversion, 2022.09.10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218733
