From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager race condition
Date: Sat, 04 Jun 2022 16:49:30 +0000
Message-ID: <171281.c1146648269@nixpkgs.nixlore.dev>
In-Reply-To: <171281@nixpkgs.nixlore.dev>
References: <171281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171281#issuecomment-1146648269
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The display manager on my laptop (with the NVIDIA driver) fails to start either. `sudo systemctl restart display-manager` doesn't work.

It happens after the nixos-21.11 update as well as nixos-22.05

```console
$ sudo nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.111, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - nixpkgs: `/nix/store/1awdrhda1fkpkfb2kvj22jisw9qw1k8p-source`
```

```console
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.111, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - nixpkgs: `/nix/store/3g25cg20m43hvsy17d7nz0jxwk79a77w-source`
```
