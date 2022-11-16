From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.8.4 -> 1.8.7
Date: Wed, 16 Nov 2022 16:27:06 +0000
Message-ID: <201441.rc1024231501@nixpkgs.nixlore.dev>
In-Reply-To: <201441.rc1024156676@nixpkgs.nixlore.dev>
References: <201441@nixpkgs.nixlore.dev> <201441.rc1024156676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201441#discussion_r1024231501
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -52,12 +51,16 @@
> [...]
> +, ripgrep
>  }:
>  
>  let
>    python = python3.withPackages (p: with p; [
>      pygobject3
>      setuptools
> +    markdown

For now, we might something like this https://github.com/NixOS/nixpkgs/pull/192766/files#r979250631, or add a comment that the `markdown` is temporary until https://github.com/fwupd/fwupd/pull/5263 is in.
