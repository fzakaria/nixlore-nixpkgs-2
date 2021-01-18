From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotdoc: init at 0.12.2
Date: Mon, 18 Jan 2021 14:45:17 +0000
Message-ID: <98767.rc559615126@nixpkgs.nixlore.dev>
In-Reply-To: <98767.patch.fb2fc9552aac@nixpkgs.nixlore.dev>
References: <98767@nixpkgs.nixlore.dev> <98767.patch.fb2fc9552aac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98767#discussion_r559615126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hotdoc/default.nix b/pkgs/development/tools/hotdoc/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    glib
> +    json-glib
> +    libxml2
> +  ];
> +
> +  prePatch =
> +    # https://github.com/hotdoc/hotdoc/issues/210
> +  ''

```suggestion
  # https://github.com/hotdoc/hotdoc/issues/210
  prePatch = ''
```
