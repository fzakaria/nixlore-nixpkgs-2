From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.pyside6
Date: Mon, 09 Oct 2023 00:31:05 +0000
Message-ID: <259384.c1752209998@nixpkgs.nixlore.dev>
In-Reply-To: <259384@nixpkgs.nixlore.dev>
References: <259384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259384#issuecomment-1752209998
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build --attr pkgs.python3Packages.pyside6` completes successfully on current master (commit 35c640b):

```
❯ nix-build --attr pkgs.python3Packages.pyside6 --keep-failed --show-trace 
[omitted]
/nix/store/hi47jj63va2f4sl27mqi3znkr06av5cz-pyside6-6.5.2
❯ echo $?
0
```

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.4112.5a237aecb572`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
