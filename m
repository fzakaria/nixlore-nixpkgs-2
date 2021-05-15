From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unpackerr: init at 0.9.4
Date: Sat, 15 May 2021 19:38:04 +0000
Message-ID: <122820.rc632997987@nixpkgs.nixlore.dev>
In-Reply-To: <122820.patch.c2ad296ebd85@nixpkgs.nixlore.dev>
References: <122820@nixpkgs.nixlore.dev> <122820.patch.c2ad296ebd85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122820#discussion_r632997987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/unpackerr/default.nix b/pkgs/servers/unpackerr/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  vendorSha256 = "1j79vmf0mkwkqrg5j6fm2b8y3a23y039kbiqkiwb56724bmd27dd";
> +
> +  meta = with lib; {
> +    description = "Extracts downloads for Radarr, Sonarr, Lidarr - Deletes extracted files after import";
> +    homepage = "https://github.com/davidnewhall/unpackerr";
> +    maintainers = with maintainers; [ nullx76 ];
> +    license = licenses.mit;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```

set by buildGoModule to this value.
