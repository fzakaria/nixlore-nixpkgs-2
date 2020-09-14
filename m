From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: does not work with Linux 5.4 kernel (on NixOS)
Date: Mon, 14 Sep 2020 13:15:31 +0000
Message-ID: <97406.c692044540@nixpkgs.nixlore.dev>
In-Reply-To: <97406@nixpkgs.nixlore.dev>
References: <97406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97406#issuecomment-692044540
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak, sorry, i removed the comment. In any case, I've just tested, and i have the same problem with:
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.64, NixOS, 20.09alpha235.e0508c81809 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(alexey): `""`
 - channels(root): `"nixos-20.09alpha235.e0508c81809"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
