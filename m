From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remove me as maintainer
Date: Sun, 28 Feb 2021 19:09:16 +0000
Message-ID: <114676.rc584345064@nixpkgs.nixlore.dev>
In-Reply-To: <114676.patch.3a6ba9ea5b27@nixpkgs.nixlore.dev>
References: <114676@nixpkgs.nixlore.dev> <114676.patch.3a6ba9ea5b27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114676#discussion_r584345064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/nx-libs/default.nix b/pkgs/tools/X11/nx-libs/default.nix
> @@ -42,7 +42,6 @@ stdenv.mkDerivation rec {
>      description = "NX X server based on Xnest";
>      homepage = "https://github.com/ArcticaProject/nx-libs";
>      license = lib.licenses.gpl2;

```suggestion
    license = lib.licenses.gpl2;
    maintainers = with lib.maintainers; [ ];
```
