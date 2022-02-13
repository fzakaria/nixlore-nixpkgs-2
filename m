From: "Xe" <Xe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snaps created with snapTools.makeSnap are broken if used with snapd >=2.36
Date: Sun, 13 Feb 2022 19:50:53 +0000
Message-ID: <100618.c1038385094@nixpkgs.nixlore.dev>
In-Reply-To: <100618@nixpkgs.nixlore.dev>
References: <100618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100618#issuecomment-1038385094
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this today as well:

```
xe@magnemite:~$ snap --version                                                                                                                                                                                                  snap    2.54.2                                                                                                                                                                                                                  snapd   2.54.2                                                                                                                                                                                                                  series  16                                                                                                                                                                                                                      ubuntu  20.04                                                                                                                                                                                                                   kernel  5.4.0-97-generic
```

```
$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                      - system: `"x86_64-linux"`                                                                                                                                                                                                      - host os: `Linux 5.10.90, NixOS, 22.05 (Quokka)`                                                                                                                                                                               - multi-user?: `yes`                                                                                                                                                                                                            - sandbox: `yes`                                                                                                                                                                                                                - version: `nix-env (Nix) 2.5.1`                                                                                                                                                                                                - channels(root): `"home-manager, nixos-22.05pre346004.5aaed40d22f"`                                                                                                                                                            - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
