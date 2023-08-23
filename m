From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] walk: init at 1.5.2
Date: Wed, 23 Aug 2023 09:51:04 +0000
Message-ID: <250847.rc1302772959@nixpkgs.nixlore.dev>
In-Reply-To: <250847.patch.77646e0d7a97@nixpkgs.nixlore.dev>
References: <250847@nixpkgs.nixlore.dev> <250847.patch.77646e0d7a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250847#discussion_r1302772959
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/walk/default.nix b/pkgs/applications/file-managers/walk/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  vendorHash = "sha256-EYwfoTVcgV12xF/cv9O6QgXq9Gtc9qK9EmZNjXS4kC8=";
> +
> +  meta = with lib; {
> +    description = "Terminal file manager";
> +    homepage = "https://github.com/antonmedv/walk";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ portothree surfaceflinger ];
> +  };

Consider adding the meta.mainProgram attribute here. Especially when using the llama alias with lib.getExe that would make a difference.
