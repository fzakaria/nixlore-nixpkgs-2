From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add `extraEntries` and `extraFiles` options
Date: Sun, 19 Dec 2021 04:58:07 +0000
Message-ID: <150408.rc771897530@nixpkgs.nixlore.dev>
In-Reply-To: <150408.rc771829931@nixpkgs.nixlore.dev>
References: <150408@nixpkgs.nixlore.dev> <150408.rc771829931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150408#discussion_r771897530
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/netbootxyz-efi/default.nix b/pkgs/tools/misc/netbootxyz-efi/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, fetchurl
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "netboot.xyz-efi";
> +  version = "2.0.53";
> +
> +  src = fetchurl {

Fixed :+1:
