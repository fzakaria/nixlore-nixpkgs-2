From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndi: unpackPhase without interpolation of src
Date: Sun, 11 Jun 2023 20:38:23 +0000
Message-ID: <237249.rc1225920831@nixpkgs.nixlore.dev>
In-Reply-To: <237249.patch.6b74da4cc339@nixpkgs.nixlore.dev>
References: <237249@nixpkgs.nixlore.dev> <237249.patch.6b74da4cc339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237249#discussion_r1225920831
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ndi/default.nix b/pkgs/development/libraries/ndi/default.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [ avahi ];
>  
>    unpackPhase = ''
> -    unpackFile ${src}
> +    unpackFile ''${src}

```suggestion
    unpackFile $src
```
