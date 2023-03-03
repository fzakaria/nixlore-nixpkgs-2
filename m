From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: fix CVE-2023-26463
Date: Fri, 03 Mar 2023 13:33:09 +0000
Message-ID: <219350.rc1124460126@nixpkgs.nixlore.dev>
In-Reply-To: <219350.rc1124408313@nixpkgs.nixlore.dev>
References: <219350@nixpkgs.nixlore.dev> <219350.rc1124408313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219350#discussion_r1124460126
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/strongswan/default.nix b/pkgs/tools/networking/strongswan/default.nix
> @@ -41,6 +48,7 @@ stdenv.mkDerivation rec {
>      ./ext_auth-path.patch
>      ./firewall_defaults.patch
>      ./updown-path.patch
> +    cve_2023_26463_patch

Yes, most fetchers support `hash` these days. Few, like `fetchhg` still don't. No reason to hold us back elsewhere.
