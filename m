From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: remove seccomp support
Date: Sun, 31 Oct 2021 22:37:05 +0000
Message-ID: <144049.rc739886045@nixpkgs.nixlore.dev>
In-Reply-To: <144049.patch.fd86d63e2f79@nixpkgs.nixlore.dev>
References: <144049@nixpkgs.nixlore.dev> <144049.patch.fd86d63e2f79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144049#discussion_r739886045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntp/default.nix b/pkgs/tools/networking/ntp/default.nix
> @@ -1,11 +1,6 @@
> -{ stdenv, lib, fetchurl, openssl, perl, libcap ? null, libseccomp ? null, pps-tools }:
> +{ stdenv, lib, fetchurl, openssl, perl, pps-tools, libcap ? null, }:

```suggestion
{ stdenv, lib, fetchurl, openssl, perl, pps-tools, libcap }:
```
