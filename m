From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build from source
Date: Wed, 02 Dec 2020 02:31:57 +0000
Message-ID: <105636.rc533855060@nixpkgs.nixlore.dev>
In-Reply-To: <105636.patch.03e502e6de6b@nixpkgs.nixlore.dev>
References: <105636@nixpkgs.nixlore.dev> <105636.patch.03e502e6de6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105636#discussion_r533855060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
> @@ -1,8 +1,16 @@
> [...]
> +, makeWrapper, makeDesktopItem
> +, bison, dex2jar, flex, icoutils, jdk, libarchive
> +}:
>  
> -  pkg_path = "$out/lib/ghidra";
> +let
> +
> +  # To update: Install gradle2nix from https://github.com/tadfisher/gradle2nix

Can we convert this to a nix-shell comamnd?
