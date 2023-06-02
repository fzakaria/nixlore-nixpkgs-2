From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rootless podman unable to find OCI runtime
Date: Fri, 02 Jun 2023 05:01:50 +0000
Message-ID: <226849.c1573147305@nixpkgs.nixlore.dev>
In-Reply-To: <226849@nixpkgs.nixlore.dev>
References: <226849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226849#issuecomment-1573147305
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting the same error on Ubuntu + nix, it appeared only recently.

I can't exactly remember what triggered this, and maybe I'm convoluting, but have a vague memory of doing updates of some sort.

```
❯ nix-shell -p nix-info --run "nix-info -m"                                                      
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0-43-generic, Ubuntu, 22.04.2 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
