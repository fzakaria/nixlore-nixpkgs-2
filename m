From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanit-font: init at 2020-06-16
Date: Thu, 15 Jul 2021 17:01:55 +0000
Message-ID: <130213.rc670653773@nixpkgs.nixlore.dev>
In-Reply-To: <130213.patch.d35a78fb7d74@nixpkgs.nixlore.dev>
References: <130213@nixpkgs.nixlore.dev> <130213.patch.d35a78fb7d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130213#discussion_r670653773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kanit/default.nix b/pkgs/data/fonts/kanit/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cp $src/OFL.txt $src/documentation/{BRIEF.md,features.html} $out/share/doc/${pname}
> +    cp $src/documentation/css/fonts.css $out/share/doc/${pname}/css
> +    cp $src/fonts/otf/*.otf $out/share/fonts/opentype
> +    cp $src/fonts/ttf/*.ttf $out/share/fonts/truetype
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "http://cadsondemak.github.io/kanit/";

```suggestion
    homepage = "https://cadsondemak.github.io/kanit/";
```
