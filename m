From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: 9.55.0 -> 9.56.1
Date: Fri, 29 Apr 2022 20:39:20 +0000
Message-ID: <170336.rc862136254@nixpkgs.nixlore.dev>
In-Reply-To: <170336.patch.2047e6eb7de7@nixpkgs.nixlore.dev>
References: <170336@nixpkgs.nixlore.dev> <170336.patch.2047e6eb7de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170336#discussion_r862136254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
> @@ -30,19 +30,14 @@ let
> [...]
>    src = fetchurl {
>      url = "https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/download/gs9${lib.versions.minor version}${lib.versions.patch version}/ghostscript-${version}.tar.xz";
> -    sha512 = "27g72152mlwlalg232jxdhaf3ykgmqwi2pccbkwfygql1h9iz40plfbwbs1n0fkvm4zwzg5r9cr8g7w2dxih4jldiidv7rflxdy1is2";
> +    sha512 = "22ysgdprh960rxmxyk2fy2my47cdrhfhbrwar1955hvad54iw79l916drp92wh3qzbxw6z40i70wk00vz8bn2ryig7qgpc1q01m2npy";
>    };
>  
>    patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
