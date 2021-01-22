From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: init at 4.0.2
Date: Fri, 22 Jan 2021 10:30:10 +0000
Message-ID: <107405.rc562537544@nixpkgs.nixlore.dev>
In-Reply-To: <107405.patch.c54a2e7fd086@nixpkgs.nixlore.dev>
References: <107405@nixpkgs.nixlore.dev> <107405.patch.c54a2e7fd086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107405#discussion_r562537544
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -0,0 +1,230 @@
> [...]
> +  setupHooks = [
> +    ./hooks/gtk4-clean-immodules-cache.sh
> +    ./hooks/drop-icon-theme-cache.sh
> +  ];
> +
> +  src = fetchurl {
> +    url = "mirror://gnome/sources/gtk/${stdenv.lib.versions.majorMinor version}/gtk-${version}.tar.xz";
> +    sha256 = "1ycv1cxh3s6d7hqjrkdi5kmpw1ml1i8fvxigbngds9za4yqzav6l";

```suggestion
    sha256 = "115w3mzwm1xsi1q85qvwfm2yxpsjs2rcajgddzbnwhjicyn0frv2";
```
