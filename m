From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyoxisizer: init at 0.10.3
Date: Sun, 17 Jan 2021 23:55:32 +0000
Message-ID: <107175.rc559259042@nixpkgs.nixlore.dev>
In-Reply-To: <107175.patch.be9e01e7e01f@nixpkgs.nixlore.dev>
References: <107175@nixpkgs.nixlore.dev> <107175.patch.be9e01e7e01f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107175#discussion_r559259042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyoxidizer/default.nix b/pkgs/development/tools/pyoxidizer/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  cargoSha256 = "14k81n56w29fdwm1bwbsmb3p7nawjbvfrqg2p74a0bz33hq5iby3";
> +  depsBuildBuild = [ openssl pkgconfig python38 ];
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "A utility for producing binaries that embed Python";
> +    homepage = "https://github.com/indygreg/PyOxidizer";

Maintainer is missing.
