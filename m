From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simp1e-cursors: init at 20221103.2
Date: Sun, 04 Dec 2022 18:21:54 +0000
Message-ID: <202620.rc1039011127@nixpkgs.nixlore.dev>
In-Reply-To: <202620.patch.cff76b9e7cbd@nixpkgs.nixlore.dev>
References: <202620@nixpkgs.nixlore.dev> <202620.patch.cff76b9e7cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202620#discussion_r1039011127
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/simp1e-cursors/default.nix b/pkgs/data/icons/simp1e-cursors/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [
> +    (python3.withPackages (ps: with ps; [ pillow ]))
> +    librsvg
> +    xcursorgen
> +  ];
> +
> +  buildPhase = ''
> +    patchShebangs .

Please list the files or (at least the subdirectory if there's many) you want patched
