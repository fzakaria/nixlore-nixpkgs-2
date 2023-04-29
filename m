From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.17.0 -> 4.17.1
Date: Sat, 29 Apr 2023 14:09:30 +0000
Message-ID: <187939.rc1181083750@nixpkgs.nixlore.dev>
In-Reply-To: <187939.rc1181082408@nixpkgs.nixlore.dev>
References: <187939@nixpkgs.nixlore.dev> <187939.rc1181082408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187939#discussion_r1181083750
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
> @@ -6,11 +6,11 @@
> [...]
>    pname = "rpm";
> -  version = "4.17.0";
> +  version = "4.17.1";
>  
>    src = fetchurl {
> -    url = "http://ftp.rpm.org/releases/rpm-${lib.versions.majorMinor version}.x/rpm-${version}.tar.bz2";
> -    sha256 = "2e0d220b24749b17810ed181ac1ed005a56bbb6bc8ac429c21f314068dc65e6a";
> +    url = "https://ftp.osuosl.org/pub/rpm/releases/rpm-${lib.versions.majorMinor version}.x/rpm-${version}.tar.bz2";

Probably because it didn't have the version at the time. I don't really remember. Ideally we could use a `mirrors://` proto.
