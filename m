From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/tools: pkgconfig -> pkg-config (2)
Date: Sun, 17 Jan 2021 15:18:48 +0000
Message-ID: <109613.rc559195774@nixpkgs.nixlore.dev>
In-Reply-To: <109613.patch.d6aeae8f90a4@nixpkgs.nixlore.dev>
References: <109613@nixpkgs.nixlore.dev> <109613.patch.d6aeae8f90a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109613#discussion_r559195774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/efivar/default.nix b/pkgs/tools/system/efivar/default.nix
> @@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
>      "bindir=$(bin)/bin"
>      "mandir=$(man)/share/man"
>      "includedir=$(dev)/include"
> -    "PCDIR=$(dev)/lib/pkgconfig"

I think this is a mistake.
