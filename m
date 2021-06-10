From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: init at 0.4.0
Date: Thu, 10 Jun 2021 13:20:17 +0000
Message-ID: <126080.rc649175767@nixpkgs.nixlore.dev>
In-Reply-To: <126080.rc646678195@nixpkgs.nixlore.dev>
References: <126080@nixpkgs.nixlore.dev> <126080.rc646678195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126080#discussion_r649175767
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    libGL
> +    python3
> +    shared-mime-info # for update-mime-database
> +    wayland
> +    wayland-protocols
> +  ];
> +
> +  postPatch = ''

I think I need to add this package's `.../share/...` directory to `XDG_DATA_DIRS`. Not sure how...
