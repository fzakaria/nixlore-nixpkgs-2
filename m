From: "2gn" <2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayback: init at 0.19.1
Date: Sat, 06 May 2023 06:59:30 +0000
Message-ID: <228935.rc1186652457@nixpkgs.nixlore.dev>
In-Reply-To: <228935.rc1186423898@nixpkgs.nixlore.dev>
References: <228935@nixpkgs.nixlore.dev> <228935.rc1186423898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228935#discussion_r1186652457
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wayback/default.nix b/pkgs/tools/misc/wayback/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  vendorHash = "sha256-TC4uwJswpD5oKqF/rpXqU/h+k0jErwhguT/LkdBA83Y=";
> +
> +  doCheck = false;
> +
> +  buildInputs = [
> +    pkg-config
> +    libtool
> +  ];

Would putting those both in buildInputs and nativeBuildInputs be fine?
