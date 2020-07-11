From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] fontconfig_210: mark as insecure
Date: Sat, 11 Jul 2020 11:30:38 +0000
Message-ID: <92921.rc453185820@nixpkgs.nixlore.dev>
In-Reply-To: <92921.rc453185627@nixpkgs.nixlore.dev>
References: <92921@nixpkgs.nixlore.dev> <92921.rc453185627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92921#discussion_r453185820
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/2.10.nix b/pkgs/development/libraries/fontconfig/2.10.nix
> @@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
>      license = licenses.bsd2; # custom but very bsd-like
>      platforms = platforms.all;
>      maintainers = [ maintainers.vcunat ];
> +    knownVulnerabilities = [ "CVE-2016-5384" ];

ack, updated.
