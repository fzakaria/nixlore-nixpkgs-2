From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: virt-manager: enable aarch64-darwin
Date: Thu, 01 Jul 2021 07:18:40 +0000
Message-ID: <128767.rc662041201@nixpkgs.nixlore.dev>
In-Reply-To: <128767.rc661881914@nixpkgs.nixlore.dev>
References: <128767@nixpkgs.nixlore.dev> <128767.rc661881914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128767#discussion_r662041201
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -76,7 +78,7 @@ in stdenv.mkDerivation rec {
>    ] ++ optionals enableGlusterfs [
>      glusterfs
>    ] ++ optionals stdenv.isDarwin [
> -    libiconv gmp
> +    libiconv gmp gnumake Carbon AppKit

Could be. libvirt expects gnumake as gmake. Added this as debugging.
