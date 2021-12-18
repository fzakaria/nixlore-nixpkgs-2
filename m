From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add `extraEntries` and `extraFiles` options
Date: Sat, 18 Dec 2021 14:18:09 +0000
Message-ID: <150408.rc771829931@nixpkgs.nixlore.dev>
In-Reply-To: <150408.patch.96690c5b6620@nixpkgs.nixlore.dev>
References: <150408@nixpkgs.nixlore.dev> <150408.patch.96690c5b6620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150408#discussion_r771829931
X-GitHub-Login: pennae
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

this could probably be the entire derivation, doesn't look like there's a need for a mkDerivation wrapper around the fetch
