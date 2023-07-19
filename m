From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] banana-cursor: init at 1.0.0
Date: Wed, 19 Jul 2023 08:53:58 +0000
Message-ID: <244304.rc1267766580@nixpkgs.nixlore.dev>
In-Reply-To: <244304.patch.f48ff765a138@nixpkgs.nixlore.dev>
References: <244304@nixpkgs.nixlore.dev> <244304.patch.f48ff765a138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244304#discussion_r1267766580
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/banana-cursor/default.nix b/pkgs/data/icons/banana-cursor/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/icons
> +    mv themes/Banana $out/share/icons
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ful1e5/banana-cursor";
> +    description = "The banana cursor theme.";

```suggestion
    description = "The banana cursor theme";
```
