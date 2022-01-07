From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kitty: No "shell-integration" folder in package
Date: Fri, 07 Jan 2022 07:29:56 +0000
Message-ID: <153810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153810
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When building Kitty in nixpkgs, the "shell-integration" folder does not get copied into the output. As such, I cannot source the script to enable certain key-combinations as described on <https://sw.kovidgoyal.net/kitty/shell-integration/#shell-integration>.

### Steps To Reproduce
Steps to reproduce the behavior:
1. build the Kitty package
2. run `find ./result -name '*shell*'`
3. note there isn't any such output.

### Expected behavior
The "shell-integration" folder and its children should be copied from the source into the package.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@tex @rvolosatovs @Luflosi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.12, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - channels(root): `"nixos-22.05pre338278.b0bf5f888d3"`
 - nixpkgs: `/nix/store/k6gcnpmwjmmmkrb8y8vzj47hmhra2g5h-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153810
