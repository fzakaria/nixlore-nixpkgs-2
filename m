From: "PedroRegisPOAR" <PedroRegisPOAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Tue, 04 Jan 2022 04:53:46 +0000
Message-ID: <153364.c1004527889@nixpkgs.nixlore.dev>
In-Reply-To: <153364@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#issuecomment-1004527889
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with:

```bash
# nix build github:thiagokokada/nixpkgs/pinta-2.0#pinta
# nix flake show github:thiagokokada/nixpkgs/pinta-2.0

github:thiagokokada/nixpkgs/990066737a42f4a72188c32a6ed77d88add18d24 \
&& result/bin/pinta
```

Opened one jpeg image, tested the brunch/draw thing. It looks like it is working ok.

A few warnings:
```bash
(Pinta:195464): dconf-WARNING **: 01:41:09.807: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(Pinta:195464): dconf-WARNING **: 01:41:14.544: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(Pinta:195464): dconf-WARNING **: 01:41:14.730: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(Pinta:195464): dconf-WARNING **: 01:41:25.690: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(Pinta:195464): dconf-WARNING **: 01:41:25.691: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(Pinta:195464): dconf-WARNING **: 01:41:59.056: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(Pinta:195464): dconf-WARNING **: 01:42:04.155: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(Pinta:195464): dconf-WARNING **: 01:42:04.156: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service file
```

Some information about the system that i used to test:
```bash
nix run nixpkgs#nix-info -- --markdown
```

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
