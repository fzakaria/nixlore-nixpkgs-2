From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] CloudCompare, pdal, libe57format, MeshLabXML
Date: Thu, 25 Jun 2020 22:32:20 +0000
Message-ID: <91523.rc445874564@nixpkgs.nixlore.dev>
In-Reply-To: <91523.patch.a9850760d211@nixpkgs.nixlore.dev>
References: <91523@nixpkgs.nixlore.dev> <91523.patch.a9850760d211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91523#discussion_r445874564
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/LASzip/LASzip2.nix b/pkgs/development/libraries/LASzip/LASzip2.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "LASzip";
> +
> +  src = fetchurl {
> +    url = "https://github.com/LASzip/LASzip/archive/v${version}.tar.gz";
> +    sha256 = "b8e8cc295f764b9d402bc587f3aac67c83ed8b39f1cb686b07c168579c61fbb2";
> +  };
> +
> +  buildInputs = [cmake];

```suggestion
  nativBuildInputs = [ cmake ];
```
