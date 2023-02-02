From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] multipass: init at 1.11.0
Date: Thu, 02 Feb 2023 16:04:07 +0000
Message-ID: <214193.rc1094739380@nixpkgs.nixlore.dev>
In-Reply-To: <214193.patch.db9d730b1eca@nixpkgs.nixlore.dev>
References: <214193@nixpkgs.nixlore.dev> <214193.patch.db9d730b1eca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214193#discussion_r1094739380
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/multipass/default.nix b/pkgs/tools/virtualization/multipass/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  stdenv,
> +  qtbase,
> +  wrapQtAppsHook,
> +}: let
> +  pname = "multipass";
> +  version = "1.11.0";
> +in
> +  stdenv.mkDerivation {

`in` never indents.
```suggestion
in
stdenv.mkDerivation {
```
