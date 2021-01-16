From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lepton-eda: init at 1.9.13-20201211
Date: Sat, 16 Jan 2021 17:50:22 +0000
Message-ID: <109552.rc558981799@nixpkgs.nixlore.dev>
In-Reply-To: <109552.patch.b10ca781d771@nixpkgs.nixlore.dev>
References: <109552@nixpkgs.nixlore.dev> <109552.patch.b10ca781d771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109552#discussion_r558981799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkextra/default.nix b/pkgs/development/libraries/gtkextra/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    homepage = "http://gtkextra.sourceforge.net/";
> +    description = "GtkExtra is a useful set of widgets for creating GUI's for GTK+.";
> +    license = licenses.lgpl2;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ tesq0 ];
> +  };
> +
> +}

```suggestion
  meta = with lib; {
    homepage = "http://gtkextra.sourceforge.net/";
    description = "GtkExtra is a useful set of widgets for creating GUI's for GTK+.";
    license = licenses.lgpl2;
    platforms = platforms.linux;
    maintainers = with maintainers; [ tesq0 ];
  };
}
```

lgpl2Only or lgpl2Plus?
