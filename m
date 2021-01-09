From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobwars: init at 2.00
Date: Sat, 09 Jan 2021 20:50:32 +0000
Message-ID: <108884.rc554471416@nixpkgs.nixlore.dev>
In-Reply-To: <108884.patch.56a83d03bf06@nixpkgs.nixlore.dev>
References: <108884@nixpkgs.nixlore.dev> <108884.patch.56a83d03bf06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108884#discussion_r554471416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/blobwars/default.nix b/pkgs/games/blobwars/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "blobwars";
> +  version = "2.00";
> +  src = fetchurl {
> +    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
> +    sha256 = "c406279f6cdf2aed3c6edb8d8be16efeda0217494acd525f39ee2bd3e77e4a99";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig gettext ];

```suggestion
  nativeBuildInputs = [ pkg-config gettext ];
```
