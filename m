From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-book: init at 0.0.14.fix
Date: Tue, 06 Jul 2021 00:09:40 +0000
Message-ID: <129176.rc664161902@nixpkgs.nixlore.dev>
In-Reply-To: <129176.rc663428992@nixpkgs.nixlore.dev>
References: <129176@nixpkgs.nixlore.dev> <129176.rc663428992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129176#discussion_r664161902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/beam-book/default.nix b/pkgs/tools/misc/beam-book/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    # is problematic in non-interactive shell sessions.
> +    # https://stackoverflow.com/a/43042363
> +    ./add-HEAD-to-git-shortlog.patch
> +  ];
> +
> +  # Patch shebangs after we apply all patches
> +  postPatch = ''
> +    patchShebangs .

Yes, exactly.
