From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: 0.47.04 -> 0.47.05
Date: Mon, 01 Mar 2021 09:59:27 +0000
Message-ID: <114710.rc584580398@nixpkgs.nixlore.dev>
In-Reply-To: <114710.patch.eb41bf549b60@nixpkgs.nixlore.dev>
References: <114710@nixpkgs.nixlore.dev> <114710.patch.eb41bf549b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114710#discussion_r584580398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
> @@ -58,6 +58,13 @@ let
> [...]
> +    "0.47.05" = {
> +      dfHackRelease = "0.47.05-beta1";
> +      sha256 = "sha256-i/LPUBnkHPkPJPWuMl/QuaKve8wg+1T/P9YEYoCzK/8=";
> +      xmlRev = "d531710a807ea842ca0cf40a583eccfa88e1dfbb";
> +      prerelease = false;
> +    };
> +
>    };

```suggestion
    };
  };
```
