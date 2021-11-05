From: "tshaynik" <tshaynik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zrythm: init at 1.0.0-alpha.26.0.13
Date: Fri, 05 Nov 2021 19:15:31 +0000
Message-ID: <144547.rc743919067@nixpkgs.nixlore.dev>
In-Reply-To: <144547.rc743230464@nixpkgs.nixlore.dev>
References: <144547@nixpkgs.nixlore.dev> <144547.rc743230464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144547#discussion_r743919067
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -0,0 +1,175 @@
> [...]
> +        sratom
> +        vamp-plugin-sdk
> +        xdg-utils
> +        xxHash
> +        zstd
> +      ];
> +
> +  src = fetchFromGitHub {

fixed!
