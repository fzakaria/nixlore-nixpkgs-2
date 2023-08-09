From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-rp2040: init at version 0.12.0
Date: Wed, 09 Aug 2023 02:23:13 +0000
Message-ID: <179713.rc1287861283@nixpkgs.nixlore.dev>
In-Reply-To: <179713.patch.954971826364@nixpkgs.nixlore.dev>
References: <179713@nixpkgs.nixlore.dev> <179713.patch.954971826364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179713#discussion_r1287861283
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/openocd-rp2040/default.nix b/pkgs/development/embedded/openocd-rp2040/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "openocd-rp2040";
> +  version = "0.12.0";
> +  src = fetchgit {
> +    url = "https://github.com/raspberrypi/openocd";
> +    rev = "4d87f6dcae77d3cbcd8ac3f7dc887adf46ffa504";
> +    sha256 = "sha256-4pY4Kzad53mmnnJDLl2FBDuulUldIo1NcNYzZKSCZts=";
> +  };

```suggestion
  src = fetchgit {
    url = "https://github.com/raspberrypi/openocd";
    rev = "4d87f6dcae77d3cbcd8ac3f7dc887adf46ffa504";
    sha256 = "sha256-4pY4Kzad53mmnnJDLl2FBDuulUldIo1NcNYzZKSCZts=";
    fetchSubmodules = true
  };
```
