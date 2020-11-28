From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tap-plugins: init at 1.0.1
Date: Sat, 28 Nov 2020 05:49:21 +0000
Message-ID: <90580.rc531910030@nixpkgs.nixlore.dev>
In-Reply-To: <90580.patch.5e0cf323e7cb@nixpkgs.nixlore.dev>
References: <90580@nixpkgs.nixlore.dev> <90580.patch.5e0cf323e7cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90580#discussion_r531910030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tap-plugins/default.nix b/pkgs/applications/audio/tap-plugins/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchurl, ladspa-sdk, ... }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tap-plugins";
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/tap-plugins/files/tap-plugins/1.0.0/tap-plugins-1.0.0.tar.gz";

```suggestion#
    url = ""mirror://sourceforge/project/${pname}/files/${pname}/${pname}-${version}.tar.gz""
```
