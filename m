From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Reorganize windowmaker dockapps
Date: Sat, 07 Nov 2020 03:25:57 +0000
Message-ID: <103050.rc519089489@nixpkgs.nixlore.dev>
In-Reply-To: <103050.patch.04e33d64aaf0@nixpkgs.nixlore.dev>
References: <103050@nixpkgs.nixlore.dev> <103050.patch.04e33d64aaf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103050#discussion_r519089489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/windowmaker/dockapps/libdockapp.nix b/pkgs/applications/window-managers/windowmaker/dockapps/libdockapp.nix
> @@ -0,0 +1,26 @@
> [...]
> +  # There is a bug on --with-font
> +  configureFlags = [ "--with-examples=no" "--with-font=no" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A library providing a framework for dockapps";
> +    homepage = "https://www.dockapps.net/libdockapp";
> +    license = licenses.gpl2Plus;
> +    maintainers = [ maintainers.bstrik ];

```suggestion
    maintainers = with maintainers; [ bstrik ];
```
