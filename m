From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ps-rs: init at 6.5.0
Date: Sat, 18 Mar 2023 14:29:24 +0000
Message-ID: <221183.rc1141027297@nixpkgs.nixlore.dev>
In-Reply-To: <221183.patch.ff68cad0728e@nixpkgs.nixlore.dev>
References: <221183@nixpkgs.nixlore.dev> <221183.patch.ff68cad0728e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221183#discussion_r1141027297
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-ps-rs/default.nix b/pkgs/development/tools/git-ps-rs/default.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +, pkg-config
> +, libgpg-error
> +, gpgme
> +, dbus
> +, openssl }:

```suggestion
{ lib
, fetchFromGitHub
, rustPlatform
, stdenv
, pkg-config
, libgpg-error
, gpgme
, dbus
, openssl
, Security
}:
```

Added `stdenv` and `Security`
