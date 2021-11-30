From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-desktop: init at 8.0.0
Date: Tue, 30 Nov 2021 19:20:40 +0000
Message-ID: <146940.rc759589457@nixpkgs.nixlore.dev>
In-Reply-To: <146940.patch.32623fcca0a1@nixpkgs.nixlore.dev>
References: <146940@nixpkgs.nixlore.dev> <146940.patch.32623fcca0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146940#discussion_r759589457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tetrio-desktop/default.nix b/pkgs/games/tetrio-desktop/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tetrio-desktop";
> +  version = "8.0.0";
> +
> +  src = fetchurl {
> +    url = "https://tetr.io/about/desktop/builds/TETR.IO%20Setup.deb";

```suggestion
    url = "https://web.archive.org/web/20211130172544/https://tetr.io/about/desktop/builds/TETR.IO%20Setup.deb";
```
