From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volare: init at 1.8.1.0
Date: Wed, 12 Jul 2023 20:20:49 +0000
Message-ID: <242439.rc1261685395@nixpkgs.nixlore.dev>
In-Reply-To: <242439.patch.ebe9ae8ee4b6@nixpkgs.nixlore.dev>
References: <242439@nixpkgs.nixlore.dev> <242439.patch.ebe9ae8ee4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242439#discussion_r1261685395
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/volare/default.nix b/pkgs/applications/window-managers/volare/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +      This means, compared to other tiling compositors, volare is more static:
> +      new windows will show up as new tabs in the current container instead of
> +      rearranging the screen layout.
> +    '';
> +    homepage    = "https://codeberg.org/raboof/volare";
> +    license     = licenses.mit;
> +    platforms   = platforms.linux;
> +    maintainers = with maintainers; [ raboof ];

Since it appears that you are the upstream author as well as the package maintainer, please move the patches upstream.
