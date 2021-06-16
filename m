From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:18:43 +0000
Message-ID: <126993.rc652846970@nixpkgs.nixlore.dev>
In-Reply-To: <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r652846970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eventlog/default.nix b/pkgs/development/libraries/eventlog/default.nix
> @@ -1,10 +1,11 @@
> [...]
> -  name = "eventlog-0.2.12";
> +stdenv.mkDerivation rec {
> +  pname = "eventlog";
> +  version = "0.2.12";
>  
>    src = fetchurl {
> -    url = "http://www.balabit.com/downloads/files/eventlog/0.2/eventlog_0.2.12.tar.gz";
> +    url = "http://www.balabit.com/downloads/files/eventlog/${lib.versions.majorMinor version}/${pname}_${version}.tar.gz";

No longer available and redirects to https://www.oneidentity.com/
