From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libextractor: 1.9 -> 1.11, add me as maintainer
Date: Tue, 09 Feb 2021 00:01:47 +0000
Message-ID: <97142.rc572463229@nixpkgs.nixlore.dev>
In-Reply-To: <97142.patch.abc2349740d3@nixpkgs.nixlore.dev>
References: <97142@nixpkgs.nixlore.dev> <97142.patch.abc2349740d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97142#discussion_r572463229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libextractor/default.nix b/pkgs/development/libraries/libextractor/default.nix
> @@ -20,28 +20,16 @@ assert gtkSupport -> glib != null && gtk3 != null;
>  assert videoSupport -> ffmpeg_3 != null && libmpeg2 != null;
>  
>  stdenv.mkDerivation rec {
> -  name = "libextractor-1.9";
> +  pname = "libextractor";
> +  version = "1.10";
> +  name = "${pname}-${version}";

```suggestion
```

done automatically by mkDerivation.
