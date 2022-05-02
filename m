From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Mon, 02 May 2022 02:33:12 +0000
Message-ID: <169966.rc862562928@nixpkgs.nixlore.dev>
In-Reply-To: <169966.rc862361423@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.rc862361423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r862562928
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
> @@ -0,0 +1,49 @@
> +{ lib, stdenv, fetchFromGitHub, kernel, kmod, gnugrep }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "vmware-modules";
> +  version = "16.2.3-${kernel.version}";

Done, `vmware-modules` now try to fetch workstation's version tag of `vmware-host-modules`
