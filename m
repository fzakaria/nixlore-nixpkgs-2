From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hub: unstable-2022-04-04 -> unstable-2022-12-01
Date: Mon, 27 Feb 2023 16:54:43 +0000
Message-ID: <217636.rc1119022337@nixpkgs.nixlore.dev>
In-Reply-To: <217636.patch.36fbc69d4143@nixpkgs.nixlore.dev>
References: <217636@nixpkgs.nixlore.dev> <217636.patch.36fbc69d4143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217636#discussion_r1119022337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/hub/default.nix b/pkgs/applications/version-management/hub/default.nix
> @@ -12,20 +12,33 @@
> [...]
> -    rev = "363513a0f822a8bde5b620e5de183702280d4ace";
> -    sha256 = "sha256-jipZHmGtPTsztTeVZofaMReU4AEU9k6mdw9YC4KKB1Q=";
> +    rev = "38bcd4ae469e5f53f01901340b715c7658ab417a";
> +    hash = "sha256-V2GvwKj0m2UXxE42G23OHXyAsTrVRNw1p5CAaJxGYog=";
>    };
>  
> +  patches = [
> +    # Fix `fish` completions

```suggestion
    # Fix `fish` completions
    # https://github.com/github/hub/pull/3036
```
