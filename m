From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Zoned Storage libraries + helper executables
Date: Sun, 04 Sep 2022 12:53:10 +0000
Message-ID: <189672.rc962309237@nixpkgs.nixlore.dev>
In-Reply-To: <189672.patch.fc653b0ad678@nixpkgs.nixlore.dev>
References: <189672@nixpkgs.nixlore.dev> <189672.patch.fc653b0ad678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189672#discussion_r962309237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libnvme/default.nix b/pkgs/os-specific/linux/libnvme/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ninja,
> +  openssl,
> +  perl,
> +  pkg-config,
> +  python3,
> +  stdenv,
> +  systemd,
> +}:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, json_c
, libuuid
, meson
, ninja
, openssl
, perl
, pkg-config
, python3
, systemd
}:

```
