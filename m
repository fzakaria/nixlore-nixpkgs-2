From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Submit/newm
Date: Fri, 08 Jul 2022 00:50:25 +0000
Message-ID: <153264.rc916376258@nixpkgs.nixlore.dev>
In-Reply-To: <153264.patch.df596ab630c6@nixpkgs.nixlore.dev>
References: <153264@nixpkgs.nixlore.dev> <153264.patch.df596ab630c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153264#discussion_r916376258
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywm/default.nix b/pkgs/development/python-modules/pywm/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  LC_ALL = "en_US.UTF-8";
> +
> +  meta =  with lib; {
> +    description = "Wayland compositor core";
> +    longDescription = ''
> +      Python based Wayland compositor library based on wlroots.
> +      Backend for the compositor newm.
> +    '';

```suggestion
    description = "Python based Wayland compositor library based on wlroots";
```

The `longDescription`, when present, should be a longer, more descriptive text.
