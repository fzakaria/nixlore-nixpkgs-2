From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Librewolf build is broken
Date: Mon, 16 May 2022 06:00:19 +0000
Message-ID: <173129.c1127251409@nixpkgs.nixlore.dev>
In-Reply-To: <173129@nixpkgs.nixlore.dev>
References: <173129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173129#issuecomment-1127251409
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the exact same issue but my machine is a little slower :|. Also this means `unstable` (not just Git `master`) is now broken.

```
buildPhase completed in 1 hours 20 minutes 59 seconds
```

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.5-zen1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220512_d354fc3`
 - channels(root): `"nixos"`
 - channels(toastal): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
