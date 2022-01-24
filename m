From: "nigelgbanks" <nigelgbanks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify cannot add local file
Date: Mon, 24 Jan 2022 18:49:31 +0000
Message-ID: <120070.c1020428627@nixpkgs.nixlore.dev>
In-Reply-To: <120070@nixpkgs.nixlore.dev>
References: <120070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120070#issuecomment-1020428627
X-GitHub-Login: nigelgbanks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still seems to be an issue.

```bash
nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                                                                                                                                  Mon 24 Jan 2022 18:46:38 GMT
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.12, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(nbanks): `""`
 - channels(root): `"nixos-21.05.4116.46251a79f75"`
 - nixpkgs: `/etc/nixpkgs`
```

I'm using flakes so `channels` above is not applicable I'm on.

```json
    "nixos-stable": {
      "locked": {
        "lastModified": 1641423937,
        "narHash": "sha256-iIBSDySeZ79FDFiI5but9EtOIRc5Ncu/gq27Hg/yXjo=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "e67c94a1adbb5cf8a0448bc9c434589b2dd293c2",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-21.11",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```

```bash
Spotify version 1.1.72.439.gc253025e, Copyright (c) 2021, Spotify Ltd
```
