From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add GlamorousToolkit package
Date: Sat, 05 Aug 2023 11:57:22 +0000
Message-ID: <240139.rc1285034836@nixpkgs.nixlore.dev>
In-Reply-To: <240139.patch.f64231965061@nixpkgs.nixlore.dev>
References: <240139@nixpkgs.nixlore.dev> <240139.patch.f64231965061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240139#discussion_r1285034836
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glamoroustoolkit/default.nix b/pkgs/development/tools/glamoroustoolkit/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://gtoolkit.com";
> +    description = "The GlamorousToolkit Development Environment";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = [ lib.maintainers.akgrant43 ];
> +  };

```suggestion
  meta = {
    homepage = "https://gtoolkit.com";
    description = "The GlamorousToolkit Development Environment";
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.akgrant43 ];
    platforms = lib.platforms.linux;
  };
```
