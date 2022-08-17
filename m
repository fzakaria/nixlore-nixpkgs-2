From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rPackages.ExomeDepth 1.1.15 : error: expected ';' before 'extern' in mathcalls.h
Date: Wed, 17 Aug 2022 12:37:32 +0000
Message-ID: <187113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187113
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix build nixpkgs#rPackages.ExomeDepth

### Build log
https://gist.github.com/apraga/2b944b217226553759ae94379e13547e


### Additional context
What I don’t understand is that only the macro after `#if defined __USE_XOPEN_EXTENDED || defined __USE_ISOC99` fails, even though the syntax is similar. I’ve tried to compile with `-std=c11`, but to no avail.

### Notify maintainers
@jbedo 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.16.3-microsoft-standard-WSL2, Ubuntu, 20.04.4 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(apraga): `"nixpkgs"`
 - nixpkgs: `/home/apraga/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187113
