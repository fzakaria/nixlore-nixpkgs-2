From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guestfs-tools: init at 1.48.2
Date: Fri, 07 Oct 2022 11:01:12 +0000
Message-ID: <194457.rc989964336@nixpkgs.nixlore.dev>
In-Reply-To: <194457.patch.023d57eae762@nixpkgs.nixlore.dev>
References: <194457@nixpkgs.nixlore.dev> <194457.patch.023d57eae762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194457#discussion_r989964336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/guestfs-tools/default.nix b/pkgs/tools/virtualization/guestfs-tools/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "guestfs-tools";
> +  version = "1.48.2";
> +
> +  src = fetchurl {
> +    url = "https://download.libguestfs.org/${pname}/${lib.versions.majorMinor version}-stable/${pname}-${version}.tar.gz";

We don't need to substitute pname here
