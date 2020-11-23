From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide libwpe for webkitgtk in Wayland
Date: Mon, 23 Nov 2020 23:36:08 +0000
Message-ID: <103728.rc529065683@nixpkgs.nixlore.dev>
In-Reply-To: <103728.patch.73a958cfccca@nixpkgs.nixlore.dev>
References: <103728@nixpkgs.nixlore.dev> <103728.patch.73a958cfccca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103728#discussion_r529065683
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwpe/fdo.nix b/pkgs/development/libraries/libwpe/fdo.nix
> @@ -0,0 +1,51 @@
> [...]
> +    pkgconfig
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Freedesktop.org backend for WPE WebKit";
> +    license = licenses.bsd2;
> +    homepage = "https://wpewebkit.org";
> +    maintainers = [ maintainers.matthewbauer ];

```suggestion
    maintainers = with maintainers; [ matthewbauer ];
```
