From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.vhba: 20190831 -> 20210418
Date: Mon, 30 Aug 2021 14:31:30 +0000
Message-ID: <136175.rc698539452@nixpkgs.nixlore.dev>
In-Reply-To: <136175.patch.18c5559ab8a2@nixpkgs.nixlore.dev>
References: <136175@nixpkgs.nixlore.dev> <136175.patch.18c5559ab8a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136175#discussion_r698539452
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/cdemu/vhba.nix b/pkgs/misc/emulators/cdemu/vhba.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "vhba";
> -  version = "20190831";
> +  version = "20210418";

Apparently the accompanying user space packages (also in `pkgs/misc/emulators/cdemu/`) have been updated as well: https://cdemu.sourceforge.io/project/#download

We may want to update these in lock-step, in order to avoid any compatibility issues.
