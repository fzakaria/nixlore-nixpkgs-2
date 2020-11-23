From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init cog at 0.6.0
Date: Mon, 23 Nov 2020 23:37:11 +0000
Message-ID: <96140.rc529066042@nixpkgs.nixlore.dev>
In-Reply-To: <96140.patch.8f027e6b6578@nixpkgs.nixlore.dev>
References: <96140@nixpkgs.nixlore.dev> <96140.patch.8f027e6b6578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96140#discussion_r529066042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwpe/default.nix b/pkgs/development/libraries/libwpe/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig meson ninja ];
> +
> +  meta = with stdenv.lib; {
> +    description = "General-purpose library for WPE WebKit";
> +    license = licenses.bsd2;
> +    homepage = "https://wpewebkit.org";
> +    maintainers = [ maintainers.matthewbauer ];

```suggestion
    maintainers = with maintainers; [ matthewbauer ];
```
