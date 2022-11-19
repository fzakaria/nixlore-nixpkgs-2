From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go2tv: init at 1.13.0
Date: Sat, 19 Nov 2022 03:16:32 +0000
Message-ID: <199231.rc1027024514@nixpkgs.nixlore.dev>
In-Reply-To: <199231.patch.a4bdbb7073ee@nixpkgs.nixlore.dev>
References: <199231@nixpkgs.nixlore.dev> <199231.patch.a4bdbb7073ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199231#discussion_r1027024514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/go2tv/default.nix b/pkgs/applications/video/go2tv/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-ZHKfBKOX3/kVR6Nc+jSmLgfmpihc6QMb6NvTFlsBr5E=";
> +  };
> +
> +  vendorSha256 = "sha256-msXfXFWXyZeT6zrRPZkBV7PEyPqYkx+JlpTWUwgFavI=";
> +
> +  doCheck = false;
> +

```suggestion

  nativeBuildInputs = [ pkg-config ];

```
