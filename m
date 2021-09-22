From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libstdc++.so.6 from GCC requires GLIBC_2.33 but gets linked with glibc-2.32
Date: Wed, 22 Sep 2021 11:47:14 +0000
Message-ID: <138821.c924853217@nixpkgs.nixlore.dev>
In-Reply-To: <138821@nixpkgs.nixlore.dev>
References: <138821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138821#issuecomment-924853217
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, don't worry, it definitely will.

`nix-info` output:

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.16, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - channels(root): `"nixos-21.11pre317242.bc9b956714e, home-manager"`
 - channels(pavel): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

I'm not sure if it would help anyone if I re-format the issue report according to the template, so I would probably leave it as is.
