From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Sun, 21 Mar 2021 03:52:54 +0000
Message-ID: <95831.rc598216113@nixpkgs.nixlore.dev>
In-Reply-To: <95831.r616980302@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev> <95831.r616980302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r598216113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/server.nix b/pkgs/applications/editors/rstudio/server.nix
> @@ -0,0 +1,145 @@
> [...]
> +    desktopName = "RStudio";
> +    genericName = "IDE";
> +    comment = meta.description;
> +    categories = "Development;";
> +    mimeType = "text/x-r-source;text/x-r;text/x-R;text/x-r-doc;text/x-r-sweave;text/x-r-markdown;text/x-r-html;text/x-r-presentation;application/x-r-data;application/x-r-project;text/x-r-history;text/x-r-profile;text/x-tex;text/x-markdown;text/html;text/css;text/javascript;text/x-chdr;text/x-csrc;text/x-c++hdr;text/x-c++src;";
> +  };
> +
> +  qtWrapperArgs = [ ''--suffix PATH : ${gnumake}/bin'' ];

```suggestion
  qtWrapperArgs = [ "--suffix PATH : ${gnumake}/bin" ];
```
