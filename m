From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: update source & homepage
Date: Thu, 03 Jun 2021 14:45:26 +0000
Message-ID: <125273.rc644857218@nixpkgs.nixlore.dev>
In-Reply-To: <125273.patch.dbfd999f4f6a@nixpkgs.nixlore.dev>
References: <125273@nixpkgs.nixlore.dev> <125273.patch.dbfd999f4f6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125273#discussion_r644857218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ddclient/default.nix b/pkgs/tools/networking/ddclient/default.nix
> @@ -38,9 +38,9 @@ perlPackages.buildPerlPackage rec {
> [...]
>      description = "Client for updating dynamic DNS service entries";
> -    homepage    = "https://sourceforge.net/p/ddclient/wiki/Home/";
> -    license     = licenses.gpl2Plus;
> +    homepage = "https://ddclient.net/";
> +    license = licenses.gpl2Plus;
>      # Mostly since `iproute` is Linux only.
> -    platforms   = platforms.linux;
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.linux;
    maintainers = with maintainers; [ SuperSandro2000 ];
```

I am one of the upstream devs but currently a bit inactive. Nevertheless.
