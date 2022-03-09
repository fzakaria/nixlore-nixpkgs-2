From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracee: init at 0.7.0
Date: Wed, 09 Mar 2022 18:37:54 +0000
Message-ID: <163477.rc822965037@nixpkgs.nixlore.dev>
In-Reply-To: <163477.patch.e2917e019bd8@nixpkgs.nixlore.dev>
References: <163477@nixpkgs.nixlore.dev> <163477.patch.e2917e019bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163477#discussion_r822965037
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tracee/default.nix b/pkgs/tools/security/tracee/default.nix
> @@ -0,0 +1,55 @@
> +{ stdenvNoCC, lib, fetchzip, autoPatchelfHook, elfutils, zlib }:
> +
> +stdenvNoCC.mkDerivation rec {

Wouldn't it be better to use `buildGoModule`?
