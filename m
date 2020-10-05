From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilem: init at 2.0
Date: Mon, 05 Oct 2020 08:15:05 +0000
Message-ID: <99572.rc499418904@nixpkgs.nixlore.dev>
In-Reply-To: <99572.patch.81ef443d05db@nixpkgs.nixlore.dev>
References: <99572@nixpkgs.nixlore.dev> <99572.patch.81ef443d05db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99572#discussion_r499418904
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/tilem/default.nix b/pkgs/misc/emulators/tilem/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  };
> +in
> +stdenv.mkDerivation {
> +  pname = "tilem";
> +  version = "2.0";
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/tilem/files/tilem/2.0/tilem-2.0.tar.bz2/download";
> +    name = "tilem-2.0.tar.bz2";

```suggestion
    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.bz2";
```
