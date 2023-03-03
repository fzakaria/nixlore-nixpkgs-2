From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: fix CVE-2023-26463
Date: Fri, 03 Mar 2023 12:57:16 +0000
Message-ID: <219350.rc1124419573@nixpkgs.nixlore.dev>
In-Reply-To: <219350.rc1124408313@nixpkgs.nixlore.dev>
References: <219350@nixpkgs.nixlore.dev> <219350.rc1124408313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219350#discussion_r1124419573
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/strongswan/default.nix b/pkgs/tools/networking/strongswan/default.nix
> @@ -41,6 +48,7 @@ stdenv.mkDerivation rec {
>      ./ext_auth-path.patch
>      ./firewall_defaults.patch
>      ./updown-path.patch
> +    cve_2023_26463_patch

Okay, got it! Regarding `hash` - am I right that this is the general recommendation for all of nixpkgs?
