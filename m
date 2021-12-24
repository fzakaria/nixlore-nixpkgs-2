From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helvum: 0.3.1 -> 0.3.2
Date: Fri, 24 Dec 2021 06:03:17 +0000
Message-ID: <150157.rc774887255@nixpkgs.nixlore.dev>
In-Reply-To: <150157.patch.e81875ded2af@nixpkgs.nixlore.dev>
References: <150157@nixpkgs.nixlore.dev> <150157.patch.e81875ded2af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150157#discussion_r774887255
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/helvum/default.nix b/pkgs/applications/audio/helvum/default.nix
> @@ -1,47 +1,73 @@
> [...]
> +    # enables us to use gtk4-update-icon-cache instead of gtk3 one
> +    (fetchpatch {
> +      url = "https://gitlab.freedesktop.org/ryuukyu/helvum/-/merge_requests/24.patch";
> +      sha256 = "sha256-WmI6taBL/6t587j06n0mwByQ8x0eUA5ECvGNjg2/vtk=";
> +    })
> +  ];
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
