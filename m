From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-kwin-decoration: init at 20211028
Date: Tue, 30 Nov 2021 17:28:23 +0000
Message-ID: <147002.rc759506471@nixpkgs.nixlore.dev>
In-Reply-To: <147002.patch.6b885cf4008e@nixpkgs.nixlore.dev>
References: <147002@nixpkgs.nixlore.dev> <147002.patch.6b885cf4008e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147002#discussion_r759506471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/material-kwin-decoration/default.nix b/pkgs/data/themes/material-kwin-decoration/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, kwindowsystem
> +, kiconthemes
> +, kwayland
> +}:
> +
> +mkDerivation rec {
> +  pname = "material-kwin-decoration";
> +  version = "20211028";

```suggestion
  version = "unstable-2021-10-28";
```
