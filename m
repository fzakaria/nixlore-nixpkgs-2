From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airwindows: init at unstable-2022-01-29
Date: Sun, 30 Jan 2022 00:07:31 +0000
Message-ID: <123954.rc795106551@nixpkgs.nixlore.dev>
In-Reply-To: <123954.patch.3ddec205563c@nixpkgs.nixlore.dev>
References: <123954@nixpkgs.nixlore.dev> <123954.patch.3ddec205563c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123954#discussion_r795106551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    owner = "airwindows";
> +    repo = "airwindows";
> +    rev = "0e28ead5b7dd759ad07ff7bfbd95e1e458e7fcd2";
> +    sha256 = "sha256-QUM7dKPcan9g3miZFtaf4oblYVnJ86iJiyOKi70jV/E=";
> +  };
> +
> +  vst-sdk = stdenv.mkDerivation rec {
> +    name = "vstsdk366_27_06_2016_build_61";

```suggestion
    pname = "vstsdk366";
    version = "27_06_2016_build_61";
```
