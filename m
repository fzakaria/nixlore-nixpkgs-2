From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frozen: init at unstable-2021-02-23
Date: Thu, 10 Aug 2023 10:05:18 +0000
Message-ID: <248326.rc1289884456@nixpkgs.nixlore.dev>
In-Reply-To: <248326.rc1289880033@nixpkgs.nixlore.dev>
References: <248326@nixpkgs.nixlore.dev> <248326.rc1289880033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248326#discussion_r1289884456
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/frozen/default.nix b/pkgs/development/libraries/frozen/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  buildInputs = [];
> +  nativeBuildInputs = [ meson ninja ];
> +
> +  # frozen only has internal make and bazel support
> +  # as it only consists of two source files, adding a
> +  # small meson file on the fly is the easiest option for
> +  # cross compilation support

If the PR gets closed, the patch disappears though — learned this the hard way with ZFS :D.
