From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cleanups
Date: Wed, 03 Mar 2021 19:30:13 +0000
Message-ID: <114932.rc586718489@nixpkgs.nixlore.dev>
In-Reply-To: <114932.patch.1a5a29b01653@nixpkgs.nixlore.dev>
References: <114932@nixpkgs.nixlore.dev> <114932.patch.1a5a29b01653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114932#discussion_r586718489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sawfish/default.nix b/pkgs/applications/window-managers/sawfish/default.nix
> @@ -26,37 +29,57 @@ stdenv.mkDerivation rec {
> [...]
> +      extensibility or redefinition.
>      '';
> -    homepage = "https://sawfish.fandom.com/wiki/Main_Page";
> -    license = licenses.gpl2;
> -    maintainers = [ maintainers.AndersonTorres ];
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ AndersonTorres ];
> +    platforms = with platforms; unix;

```suggestion
    platforms = platforms.unix;
```
