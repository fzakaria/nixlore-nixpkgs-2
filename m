From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxgtk32: init at 3.2.1
Date: Wed, 28 Sep 2022 22:39:11 +0000
Message-ID: <191729.rc982916982@nixpkgs.nixlore.dev>
In-Reply-To: <191729.patch.6ddbcccb6ee3@nixpkgs.nixlore.dev>
References: <191729@nixpkgs.nixlore.dev> <191729.patch.6ddbcccb6ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191729#discussion_r982916982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
> @@ -0,0 +1,173 @@
> [...]
> +        "--with-libiconv"
> +      ]
> +      ++ lib.optionals withWebKit [
> +        "--enable-webview"
> +        "--enable-webviewwebkit"
> +      ];
> +
> +    SEARCH_LIB = "${libGLU.out}/lib ${libGL.out}/lib ";

```suggestion
    SEARCH_LIB = "${libGLU.out}/lib ${libGL.out}/lib";
```
