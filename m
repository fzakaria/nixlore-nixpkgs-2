From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] SDL_compat: init at 1.2.52
Date: Fri, 13 May 2022 15:14:58 +0000
Message-ID: <172299.rc872508197@nixpkgs.nixlore.dev>
In-Reply-To: <172299.patch.2d2c3dfcac69@nixpkgs.nixlore.dev>
References: <172299@nixpkgs.nixlore.dev> <172299.patch.2d2c3dfcac69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172299#discussion_r872508197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL_compat/default.nix b/pkgs/development/libraries/SDL_compat/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +        patchelf --set-rpath "$(patchelf --print-rpath $lib):${rpath}" "$lib"
> +      fi
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "A cross-platform multimedia library - build SDL 1.2 applications against 2.0";
> +    homepage = "http://www.libsdl.org/";

```suggestion
    homepage = "https://www.libsdl.org/";
```
