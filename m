From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remove me as maintainer
Date: Sun, 28 Feb 2021 19:08:21 +0000
Message-ID: <114676.rc584344936@nixpkgs.nixlore.dev>
In-Reply-To: <114676.patch.3a6ba9ea5b27@nixpkgs.nixlore.dev>
References: <114676@nixpkgs.nixlore.dev> <114676.patch.3a6ba9ea5b27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114676#discussion_r584344936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/x11docker/default.nix b/pkgs/applications/virtualization/x11docker/default.nix
> @@ -23,7 +23,6 @@ stdenv.mkDerivation rec {
>      description = "Run graphical applications with Docker";
>      homepage = "https://github.com/mviereck/x11docker";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ jD91mZM2 ];
>      platforms = lib.platforms.linux;

```suggestion
    maintainers = with lib.maintainers; [ ];
    platforms = lib.platforms.linux;
```
