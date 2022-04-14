From: "mannp" <mannp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple python-based applications broke on nixos-unstable within the past two weeks.
Date: Thu, 14 Apr 2022 14:44:17 +0000
Message-ID: <168504.c1099260865@nixpkgs.nixlore.dev>
In-Reply-To: <168504@nixpkgs.nixlore.dev>
References: <168504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168504#issuecomment-1099260865
X-GitHub-Login: mannp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tauon broke for me too
```
Install directory: /nix/store/pis9mnrqlx177pkbfws8msv45r7i0372-tauon-7.1.3/share/tauon
Warning: Python module natsort not found
Traceback (most recent call last):
  File "/nix/store/pis9mnrqlx177pkbfws8msv45r7i0372-tauon-7.1.3/bin/.tauon-wrapped", line 247, in <module>
    exec(main)
  File "/nix/store/pis9mnrqlx177pkbfws8msv45r7i0372-tauon-7.1.3/share/tauon/t_modules/t_main.py", line 746, in <module>
    import mutagen
ModuleNotFoundError: No module named 'mutagen'
```
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.19, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"home-manager, nixos, nixos-unstable-small"`
 - channels(local): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
