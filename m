From: "kurumushi" <kurumushi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm is writing config files to /
Date: Tue, 23 Aug 2022 06:35:26 +0000
Message-ID: <187963.c1223615211@nixpkgs.nixlore.dev>
In-Reply-To: <187963@nixpkgs.nixlore.dev>
References: <187963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187963#issuecomment-1223615211
X-GitHub-Login: kurumushi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized after I posted this that I used an old iso from 21.11 to install. So I reinstalled with 22.05, and this still happens

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.60, NixOS, 22.05 (Quokka), 22.05.2609.52527082ea2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05.2609.52527082ea2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
