From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clamav: enable unit tests, add libjson-c, disable rar explicitly
Date: Tue, 08 Dec 2020 02:08:14 +0000
Message-ID: <105074.rc537977627@nixpkgs.nixlore.dev>
In-Reply-To: <105074.patch.47134948c812@nixpkgs.nixlore.dev>
References: <105074@nixpkgs.nixlore.dev> <105074.patch.47134948c812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105074#discussion_r537977627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/clamav/default.nix b/pkgs/tools/security/clamav/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchurl, pkgconfig

```suggestion
{ stdenv, fetchurl, pkg-config
```
