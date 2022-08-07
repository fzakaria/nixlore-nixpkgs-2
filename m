From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris2: compiled executables are broken on Mac
Date: Sun, 07 Aug 2022 19:38:56 +0000
Message-ID: <151223.c1207472330@nixpkgs.nixlore.dev>
In-Reply-To: <151223@nixpkgs.nixlore.dev>
References: <151223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151223#issuecomment-1207472330
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just come across this when trying to build idris2 with nix on darwin aarch64. Since idris2 is bootstrapped in the same way as this error occurs it seems it is broken in nixpkgs now for this architecture.
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.5.0, macOS 12.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixpkgs"`
 - channels(davidsmith): `"darwin, home-manager, nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 - ```
