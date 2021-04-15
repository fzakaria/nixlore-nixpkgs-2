From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] courier-prime: init at unstable-2019-12-05
Date: Thu, 15 Apr 2021 16:08:11 +0000
Message-ID: <119190.rc614203415@nixpkgs.nixlore.dev>
In-Reply-To: <119190.patch.56065b525100@nixpkgs.nixlore.dev>
References: <119190@nixpkgs.nixlore.dev> <119190.patch.56065b525100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119190#discussion_r614203415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/courier-prime/default.nix b/pkgs/data/fonts/courier-prime/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +let
> +  version = "unstable-2019-12-05";
> +  repo = "CourierPrime";
> +  rev = "7f6d46a766acd9391d899090de467c53fd9c9cb0";
> +in fetchzip rec {
> +  name = "courier-prime";
> +  url =
> +    "https://github.com/quoteunquoteapps/${repo}/archive/${rev}/${name}.zip";

```suggestion
  url = "https://github.com/quoteunquoteapps/${repo}/archive/${rev}/${name}.zip";
```
