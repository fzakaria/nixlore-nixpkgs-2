From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] candy-icons: init at unstable-2023-12-31
Date: Sun, 14 Jan 2024 15:43:50 +0000
Message-ID: <259294.rc1451755956@nixpkgs.nixlore.dev>
In-Reply-To: <259294.patch.a6fb8814b193@nixpkgs.nixlore.dev>
References: <259294@nixpkgs.nixlore.dev> <259294.patch.a6fb8814b193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259294#discussion_r1451755956
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/candy-icons/package.nix b/pkgs/by-name/ca/candy-icons/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "candy-icons";
> +  version = "unstable-2023-10-03";
> +
> +  src = fetchFromGitHub {
> +    owner = "EliverLara";
> +    repo = "candy-icons";
> +    rev = "bcf24f3308cc5e39f3e7d1bb43cb26f627f9ba8f";
> +    hash = "sha256-NCXxH04GvrPE5mQO7JrU6SkjA+BaZokhyjKsm8m9p3g=";

```suggestion
    hash = "sha256-XdYjxWf8R4b1GK2iFQnoEOWykc19ZT37ki83WeESQBM=";
```
