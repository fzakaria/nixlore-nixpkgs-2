From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: init at b9843a1
Date: Thu, 03 Sep 2020 19:18:27 +0000
Message-ID: <97028.rc483201627@nixpkgs.nixlore.dev>
In-Reply-To: <97028.patch.302cbf171c9e@nixpkgs.nixlore.dev>
References: <97028@nixpkgs.nixlore.dev> <97028.patch.302cbf171c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97028#discussion_r483201627
X-GitHub-Login: IvarWithoutBones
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

Should probably add an explanation as to why this patch is being used.
