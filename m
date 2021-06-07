From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: init at 0.4.0
Date: Mon, 07 Jun 2021 15:07:26 +0000
Message-ID: <126080.rc646678195@nixpkgs.nixlore.dev>
In-Reply-To: <126080.patch.d4726d156e22@nixpkgs.nixlore.dev>
References: <126080@nixpkgs.nixlore.dev> <126080.patch.d4726d156e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126080#discussion_r646678195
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

TODO: Get gschemas working.

Workaround: Manually run `glib-compile-schemas /nix/store/vnhi7c8gb375av3n7x2wd7hqlji5hyqd-clapper-0.33.1/share/gsettings-schemas/clapper-0.33.1/glib-2.0/schemas`
