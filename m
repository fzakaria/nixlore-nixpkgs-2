From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profiles/all_hardware: fix aarch32 check
Date: Tue, 04 Oct 2022 07:56:12 +0000
Message-ID: <193164.c1266547735@nixpkgs.nixlore.dev>
In-Reply-To: <193164@nixpkgs.nixlore.dev>
References: <193164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193164#issuecomment-1266547735
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error in question reads as follows:

```
error: attribute 'isAarch' missing

       at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/profiles/all-hardware.nix:60:24:

           59|       "hv_storvsc"
           60|     ] ++ lib.optionals pkgs.stdenv.hostPlatform.isAarch [
             |                        ^
           61|       # Most of the following falls into two categories:
       Did you mean one of isAarch32 or isAarch64?
```
