From: "mustafasegf" <mustafasegf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postman: can't run app (posix_spawn: No such file or directory (2))
Date: Mon, 10 Apr 2023 10:33:53 +0000
Message-ID: <225560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225560
X-GitHub-Login: mustafasegf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

can't run postman 10.12.0 in linux x86_64 on latest unstable branch. got error
`[80878:0410/172440.790463:FATAL:fork_and_spawn.cc(196)] posix_spawn: No such file or directory (2)`

### Notify maintainers
@johnrichardrinehart  @evanjs @tricktron @Craftzman7

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.8, NixOS, 23.05 (Stoat), 23.05.20230327.4bb072f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager-22.11.tar.gz, nixpkgs-unstable, nixos-23.05pre440928.aa1d74709f5, nixos-stable-22.11, nixos-unstable"`
 - channels(mustafa): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225560
