From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] identity: init at 0.5.0
Date: Wed, 29 Mar 2023 21:46:18 +0000
Message-ID: <223048.rc1152515773@nixpkgs.nixlore.dev>
In-Reply-To: <223048.patch.89c1b3c5a7dd@nixpkgs.nixlore.dev>
References: <223048@nixpkgs.nixlore.dev> <223048.patch.89c1b3c5a7dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223048#discussion_r1152515773
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/identity/default.nix b/pkgs/applications/graphics/identity/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    libadwaita
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://gitlab.gnome.org/YaLTeR/identity";
> +    description = "A program for comparing multiple versions of an image or video";

```suggestion
    description = "A program for comparing multiple versions of an image or video";
    homepage = "https://gitlab.gnome.org/YaLTeR/identity";
```
