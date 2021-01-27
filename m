From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package wmderland
Date: Wed, 27 Jan 2021 17:02:21 +0000
Message-ID: <101852.rc565477688@nixpkgs.nixlore.dev>
In-Reply-To: <101852.patch.b248510454fb@nixpkgs.nixlore.dev>
References: <101852@nixpkgs.nixlore.dev> <101852.patch.b248510454fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101852#discussion_r565477688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wmderland/default.nix b/pkgs/applications/window-managers/wmderland/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = {
> +    description = "Modern and minimal X11 tiling window manager";
> +    homepage = "https://github.com/aesophor/wmderland";
> +    license = lib.licenses.mit;
> +    platforms = libX11.meta.platforms;
> +    maintainers = with lib.maintainers; [ takagiy ];
> +  };
> +}

```suggestion
  meta = with lib; {
    description = "Modern and minimal X11 tiling window manager";
    homepage = "https://github.com/aesophor/wmderland";
    license = licenses.mit;
    platforms = libX11.meta.platforms;
    maintainers = with maintainers; [ takagiy ];
  };
}
```
