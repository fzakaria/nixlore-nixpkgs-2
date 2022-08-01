From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Mon, 01 Aug 2022 18:40:40 +0000
Message-ID: <181723.rc934812413@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc933913962@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc933913962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r934812413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  '';
> +
> +  cmakeFlags = [
> +    "-DPREFER_SYSTEM_ZSTD=ON"
> +    "-DPREFER_SYSTEM_XXHASH=ON"
> +    "-DPREFER_SYSTEM_GTEST=ON"
> +
> +    "-DWITH_LEGACY_FUSE=ON"

Why do we need fuse2 at all? If it is legacy we might as well not include it until someone needs it.
