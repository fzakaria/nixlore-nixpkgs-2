From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Tue, 30 Nov 2021 19:10:24 +0000
Message-ID: <146795.rc759582600@nixpkgs.nixlore.dev>
In-Reply-To: <146795.patch.86018d741b41@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev> <146795.patch.86018d741b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#discussion_r759582600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/tetrd/default.nix b/pkgs/applications/networking/tetrd/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tetrd";
> +  version = "1.0.4";
> +
> +  src = fetchurl {
> +    url = "https://download.tetrd.app/files/tetrd.linux_amd64.pkg.tar.xz";

```suggestion
    url = "https://web.archive.org/web/20211130190525/https://download.tetrd.app/files/tetrd.linux_amd64.pkg.tar.xz";
```
