From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: use the configured nix package for nixos-install
Date: Mon, 05 Oct 2020 18:10:15 +0000
Message-ID: <99615.rc499781026@nixpkgs.nixlore.dev>
In-Reply-To: <99615.rc499779090@nixpkgs.nixlore.dev>
References: <99615@nixpkgs.nixlore.dev> <99615.rc499779090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99615#discussion_r499781026
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -23,7 +23,7 @@ let
>      inherit (pkgs) runtimeShell;
>      nix = config.nix.package.out;
>      path = makeBinPath [
> -      pkgs.nixUnstable

Yeah, I was wondering how that path thing there actually worked and didn't came to a conclusion.
