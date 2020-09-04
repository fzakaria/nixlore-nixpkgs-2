From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: init at b9843a1
Date: Fri, 04 Sep 2020 04:08:34 +0000
Message-ID: <97028.rc483374121@nixpkgs.nixlore.dev>
In-Reply-To: <97028.rc483201627@nixpkgs.nixlore.dev>
References: <97028@nixpkgs.nixlore.dev> <97028.rc483201627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97028#discussion_r483374121
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/arc_unpacker/default.nix b/pkgs/tools/archivers/arc_unpacker/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = version;
> +    sha256 = "0wpl30569cip3im40p3n22s11x0172a3axnzwmax62aqlf8kdy14";
> +  };
> +
> +  nativeBuildInputs = [ cmake catch ];
> +  buildInputs = [ boost libpng libjpeg zlib openssl libwebp ];
> +
> +  patches = [ ./fix-asset-path.patch ];

Removed the patch and kept the directory structure by putting everything in `libexec` instead.
