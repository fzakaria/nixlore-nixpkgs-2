From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salmon: init at 1.10.2
Date: Thu, 21 Dec 2023 22:15:43 +0000
Message-ID: <253179.rc1434554600@nixpkgs.nixlore.dev>
In-Reply-To: <253179.patch.1fb2ef092cbb@nixpkgs.nixlore.dev>
References: <253179@nixpkgs.nixlore.dev> <253179.patch.1fb2ef092cbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253179#discussion_r1434554600
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgff/package.nix b/pkgs/by-name/li/libgff/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = {
> +    description = "A lightweight GTF/GFF parsers exposing a C++ interface";
> +    homepage = "https://github.com/COMBINE-lab/libgff";
> +    downloadPage = "https://github.com/COMBINE-lab/libgff/releases";

may as well set `changelog` like salmon
