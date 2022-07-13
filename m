From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warpd: init at 1.3.2
Date: Wed, 13 Jul 2022 16:35:22 +0000
Message-ID: <181300.rc920288309@nixpkgs.nixlore.dev>
In-Reply-To: <181300.patch.30508465d5aa@nixpkgs.nixlore.dev>
References: <181300@nixpkgs.nixlore.dev> <181300.patch.30508465d5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181300#discussion_r920288309
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/warpd/default.nix b/pkgs/applications/misc/warpd/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    libXft
> +    libXfixes
> +    libXtst
> +    libX11
> +    libXext
> +  ]
> +  ++ lib.optionals waylandSupport [ cairo libxkbcommon wayland ]
> +  ;

```suggestion
  ] ++ lib.optionals waylandSupport [
    cairo
    libxkbcommon
    wayland
  ];
```
