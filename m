From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwninit: init at 3.2.0
Date: Wed, 08 Jun 2022 00:46:53 +0000
Message-ID: <176458.rc891819148@nixpkgs.nixlore.dev>
In-Reply-To: <176458.patch.8866bb653dfc@nixpkgs.nixlore.dev>
References: <176458@nixpkgs.nixlore.dev> <176458.patch.8866bb653dfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176458#discussion_r891819148
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pwninit/default.nix b/pkgs/development/tools/misc/pwninit/default.nix
> @@ -0,0 +1,31 @@
> +{ darwin, fetchFromGitHub, lib, rustPlatform, stdenv, openssl, pkg-config, xz }:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, rustPlatform
, openssl
, pkg-config
, xz
, Security
}:
```
