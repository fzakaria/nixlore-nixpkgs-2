From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: add inkcut extension
Date: Tue, 24 Nov 2020 17:58:56 +0000
Message-ID: <98491.rc529772190@nixpkgs.nixlore.dev>
In-Reply-To: <98491.patch.297d1d6b83c9@nixpkgs.nixlore.dev>
References: <98491@nixpkgs.nixlore.dev> <98491.patch.297d1d6b83c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98491#discussion_r529772190
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions.nix b/pkgs/applications/graphics/inkscape/extensions.nix
> @@ -34,4 +36,8 @@
>        platforms = platforms.all;
>      };
>    };
> +  inkcut = (runCommand "inkcut-inkscape-plugin" {} ''
> +    mkdir -p $out/share/inkscape/extensions
> +    cp ${inkcut}/share/inkscape/extensions/* $out/share/inkscape/extensions
> +    '');

```suggestion
  '');
```
