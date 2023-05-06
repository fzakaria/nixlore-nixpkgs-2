From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Exercism is not included in the `PATH`
Date: Sat, 06 May 2023 23:27:44 +0000
Message-ID: <230419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230419
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing exercism I'm not able to use `exercism` and I need to specify full store path.
This is my current workaround:
https://github.com/JanKaifer/nixos/blob/033d62195c587fe071cc7f2c019535c54b6bd8fe/modules/common.nix#L116

### Notify maintainers

@rbasso

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.1, NixOS, 23.05 (Stoat), 23.05.git.3e313808bd2e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/persist/home/pearman/dev/jankaifer/nixos/modules/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230419
