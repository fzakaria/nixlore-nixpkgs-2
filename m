From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: using magic-wormhole gives "ZIP does not support timestamps before 1980"
Date: Mon, 06 Dec 2021 13:08:08 +0000
Message-ID: <147840.c986759028@nixpkgs.nixlore.dev>
In-Reply-To: <147840@nixpkgs.nixlore.dev>
References: <147840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147840#issuecomment-986759028
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite know how to debug this further. Running wormhole with the latest commit on the `nixos-21.11` branch Works On My Machine(tm), which is:

```
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.79, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.05.650.eaba7870ffc"`
 - channels(asymmetric): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
  ```

```
❯ nix run github:nixos/nixpkgs/e34c5379866833f41e2a36f309912fa675d687c7#magic-wormhole -- send ~/.ssh
Building zipfile..
Sending directory (35.3 kB compressed) named '.ssh'
Wormhole code is: 1-pacific-trouble
On the other computer, please run:

wormhole receive 1-pacific-trouble
```
