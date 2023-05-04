From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayback: init at 0.19.1
Date: Thu, 04 May 2023 16:40:00 +0000
Message-ID: <228935.rc1185259618@nixpkgs.nixlore.dev>
In-Reply-To: <228935.patch.142ca91f3687@nixpkgs.nixlore.dev>
References: <228935@nixpkgs.nixlore.dev> <228935.patch.142ca91f3687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228935#discussion_r1185259618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wayback/default.nix b/pkgs/tools/misc/wayback/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "wabarc";
> +    repo = "wayback";
> +    rev = "v${version}";
> +    hash = "sha256-LIWCT0/5T52VQQK4Dy6EFmFlJ02MkfvKddN/O/5zpZc=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config libtool chromium ];

Some of those don't go to buildInputs?
