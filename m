From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emblem: init at 1.1.0
Date: Tue, 31 Jan 2023 09:53:20 +0000
Message-ID: <213740.rc1091692875@nixpkgs.nixlore.dev>
In-Reply-To: <213740.patch.18eca121d2f2@nixpkgs.nixlore.dev>
References: <213740@nixpkgs.nixlore.dev> <213740.patch.18eca121d2f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213740#discussion_r1091692875
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/emblem/default.nix b/pkgs/applications/graphics/emblem/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    desktop-file-utils
> +    libadwaita
> +    librsvg
> +    libxml2
> +  ];
> +
> +  meta = with lib; {
> +    description = "Generate project icons and avatars from a symbolic icon.";

```suggestion
    description = "Generate project icons and avatars from a symbolic icon";
```
Descriptions shouldn't include a period in the end (https://nixos.org/manual/nixpkgs/unstable/#var-meta-description).
