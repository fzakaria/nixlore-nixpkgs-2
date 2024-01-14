From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] candy-icons: init at unstable-2023-12-31
Date: Sun, 14 Jan 2024 16:46:57 +0000
Message-ID: <259294.rc1451767133@nixpkgs.nixlore.dev>
In-Reply-To: <259294.patch.a6fb8814b193@nixpkgs.nixlore.dev>
References: <259294@nixpkgs.nixlore.dev> <259294.patch.a6fb8814b193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259294#discussion_r1451767133
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/candy-icons/package.nix b/pkgs/by-name/ca/candy-icons/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/EliverLara/candy-icons";
> +    description = "Sweet gradient icons";
> +    longDescription = "An icon theme colored with sweet gradients";
> +    license = licenses.gpl3Only;

```suggestion
    license = licenses.gpl3Plus;
```
Last change. Ref:
```
    This program is free software: you can redistribute it and/or modify
    it under the terms of the GNU General Public License as published by
    the Free Software Foundation, either version 3 of the License, or
    (at your option) any later version.
```
