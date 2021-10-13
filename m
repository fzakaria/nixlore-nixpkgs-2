From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nsxiv: init at 27.1
Date: Wed, 13 Oct 2021 13:32:33 +0000
Message-ID: <141497.rc728067352@nixpkgs.nixlore.dev>
In-Reply-To: <141497.patch.68d15c2c7383@nixpkgs.nixlore.dev>
References: <141497@nixpkgs.nixlore.dev> <141497.patch.68d15c2c7383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141497#discussion_r728067352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/nsxiv/default.nix b/pkgs/applications/graphics/nsxiv/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Neo Simple X Image Viewer";
> +    homepage = "https://github.com/nsxiv/nsxiv";
> +    license = lib.licenses.gpl2Plus;
> +    platforms = lib.platforms.linux;
> +  };

```suggestion
  meta = with lib; {
    description = "Neo Simple X Image Viewer";
    homepage = "https://github.com/nsxiv/nsxiv";
    license = licenses.gpl2Plus;
    platforms = platforms.linux;
  };
```

maintainer needs to be set.
