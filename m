From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: init at 1.0.5
Date: Thu, 21 Jul 2022 21:37:57 +0000
Message-ID: <182358.rc927122876@nixpkgs.nixlore.dev>
In-Reply-To: <182358.patch.018dadc99212@nixpkgs.nixlore.dev>
References: <182358@nixpkgs.nixlore.dev> <182358.patch.018dadc99212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182358#discussion_r927122876
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    in
> +    {
> +      description = "A cross-platform advanced keyboard customization tool";
> +      homepage = "https://github.com/jtroo/kanata";
> +      license = licenses.lgpl3;
> +      maintainers = with maintainers; [ linj ];
> +      platforms = platforms.linux;
> +    };

```suggestion
  meta = with lib; {
    description = "A cross-platform advanced keyboard customization tool";
    homepage = "https://github.com/jtroo/kanata";
    license = licenses.lgpl3Plus;
    maintainers = with maintainers; [ linj ];
    platforms = platforms.linux;
  };
```
