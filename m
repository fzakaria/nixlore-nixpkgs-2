From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Tue, 02 Aug 2022 03:01:17 +0000
Message-ID: <181723.rc935071142@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc933913962@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc933913962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r935071142
X-GitHub-Login: winterqt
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

@tpwrules What's your opinion on the legacy FUSE driver option; was there a reason you originally included it in your derivation?
