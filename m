From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5-blosc: init at 1.0.0
Date: Thu, 14 Jan 2021 07:05:25 +0000
Message-ID: <109326.rc557082537@nixpkgs.nixlore.dev>
In-Reply-To: <109326.patch.741aab97c441@nixpkgs.nixlore.dev>
References: <109326@nixpkgs.nixlore.dev> <109326.patch.741aab97c441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109326#discussion_r557082537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hdf5-blosc/default.nix b/pkgs/development/libraries/hdf5-blosc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "hdf5-blosc";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Blosc";
> +    repo = "${pname}";

```suggestion
    repo = pname;
```
