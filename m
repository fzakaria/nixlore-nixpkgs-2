From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbrelay: 1.0.1 -> 1.2
Date: Fri, 02 Jun 2023 06:25:44 +0000
Message-ID: <235262.rc1213973324@nixpkgs.nixlore.dev>
In-Reply-To: <235262.rc1212320501@nixpkgs.nixlore.dev>
References: <235262@nixpkgs.nixlore.dev> <235262.rc1212320501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235262#discussion_r1213973324
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usbrelay/default.nix b/pkgs/os-specific/linux/usbrelay/default.nix
> @@ -1,13 +1,13 @@
>  { stdenv, lib, fetchFromGitHub, hidapi, installShellFiles }:
>  stdenv.mkDerivation rec {

Thanks for letting me know about finatAttrs. I've updated the package.
