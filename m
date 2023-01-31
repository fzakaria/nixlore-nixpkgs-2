From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emblem: init at 1.1.0
Date: Tue, 31 Jan 2023 09:51:38 +0000
Message-ID: <213740.rc1091690759@nixpkgs.nixlore.dev>
In-Reply-To: <213740.patch.18eca121d2f2@nixpkgs.nixlore.dev>
References: <213740@nixpkgs.nixlore.dev> <213740.patch.18eca121d2f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213740#discussion_r1091690759
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/emblem/default.nix b/pkgs/applications/graphics/emblem/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Generate project icons and avatars from a symbolic icon.";
> +    homepage = "https://gitlab.gnome.org/World/design/emblem";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    maintainer = with maintainers; [ foo-dogsquared ];

```suggestion
    maintainers = with maintainers; [ foo-dogsquared ];
```
