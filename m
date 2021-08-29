From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lite-xl: init at 2.0.1
Date: Sun, 29 Aug 2021 14:05:39 +0000
Message-ID: <136095.rc698021733@nixpkgs.nixlore.dev>
In-Reply-To: <136095.rc698020228@nixpkgs.nixlore.dev>
References: <136095@nixpkgs.nixlore.dev> <136095.rc698020228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136095#discussion_r698021733
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lite-xl/default.nix b/pkgs/applications/editors/lite-xl/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +    # this patch makes meson fallback to local dependency instead of fetching it.
> +    ./meson-fallback.patch
> +    # this patch replaces unpack() with table.unpack(). this should be removed when the next release is proposed (2.0.2). Check PR #435.
> +    ./table-unpack.patch
> +  ];
> +
> +  # Nix automatically tries to run meson
> +  configurePhase = " ";

never heard of that option at all, should've checked the docs!
