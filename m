From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc-gitology: init at unstable-2023-06-22
Date: Mon, 18 Nov 2024 13:33:46 +0000
Message-ID: <252010.rc1846592144@nixpkgs.nixlore.dev>
In-Reply-To: <252010.r2442633112@nixpkgs.nixlore.dev>
References: <252010@nixpkgs.nixlore.dev> <252010.r2442633112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252010#discussion_r1846592144
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/misc-gitology/default.nix b/pkgs/applications/version-management/misc-gitology/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      -type f \
> +      -executable \
> +      -maxdepth 1 \
> +      -exec install --target-directory=$out/bin/ {} +
> +  '';
> +
> +  meta = with lib; {
> +    description = " An assortment of scripts around Git";

```suggestion
    description = "Assortment of scripts around Git";
```
