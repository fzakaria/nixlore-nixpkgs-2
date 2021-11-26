From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pngoptimizer: init at 2.7
Date: Fri, 26 Nov 2021 11:28:59 +0000
Message-ID: <147442.rc757428312@nixpkgs.nixlore.dev>
In-Reply-To: <147442.patch.06371f386848@nixpkgs.nixlore.dev>
References: <147442@nixpkgs.nixlore.dev> <147442.patch.06371f386848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147442#discussion_r757428312
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pngoptimizer/default.nix b/pkgs/tools/graphics/pngoptimizer/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rmdir $out/usr
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://psydk.org/pngoptimizer";
> +    description = "PNG optimizer and converter";
> +    # https://github.com/hadrien-psydk/pngoptimizer#license-information
> +    license = with lib.licenses; [ gpl2Only lgpl21Only zlib ];

```suggestion
    license = with licenses; [ gpl2Only lgpl21Only zlib ];
```
we already have with lib a few lines above so this is not required.
