From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] page: 4.6.0 -> 4.6.3
Date: Fri, 22 Sep 2023 06:31:18 +0000
Message-ID: <256067.rc1333937907@nixpkgs.nixlore.dev>
In-Reply-To: <256067.patch.f0ae112052aa@nixpkgs.nixlore.dev>
References: <256067@nixpkgs.nixlore.dev> <256067.patch.f0ae112052aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256067#discussion_r1333937907
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/page/default.nix b/pkgs/tools/misc/page/default.nix
> @@ -1,26 +1,34 @@
> [...]
> -    sha256 = "sha256-iK8XRPT/0PG3szIRkHvUIdgJC1XsuBbDKk25RvwSViQ=";
> +    hash = "sha256-uNdtgx9/9+KOfQvHiKNrT8NFWtR2tfJuI2bMwywBC/4=";
>    };
>  
> +  cargoHash = "sha256-ctYQMBAdSUfEek2vcCa3gnI9N6ZG9b+VvtAzT20jlXY=";
> +
> +  cargoPatches = [
> +    # Cargo.lock is outdated.

```suggestion
    # Cargo.lock is outdated.
    # https://github.com/I60R/page/pull/45
```
