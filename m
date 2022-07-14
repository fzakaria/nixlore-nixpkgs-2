From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hasura-cli reports version dev
Date: Thu, 14 Jul 2022 22:16:25 +0000
Message-ID: <181533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181533
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When asking which version is used the binary says 'dev'

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix run nixpkgs#hasura-cli version

### Expected behavior
It should report the version from the derivation.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
My solution would be to patch the scripts/get_version.sh before buildPhase to inject the version

### Notify maintainers

@samuela just to link with the issue sent to hasura for darwin support

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181533
