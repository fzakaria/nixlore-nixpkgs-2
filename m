From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] img-cat: init at 1.2.0
Date: Wed, 28 Oct 2020 15:11:14 +0000
Message-ID: <101937.rc513524744@nixpkgs.nixlore.dev>
In-Reply-To: <101937.patch.ff7f34e7bf59@nixpkgs.nixlore.dev>
References: <101937@nixpkgs.nixlore.dev> <101937.patch.ff7f34e7bf59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101937#discussion_r513524744
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/img-cat/default.nix b/pkgs/applications/graphics/img-cat/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "imgcat";
> +    rev = "v${version}";
> +    sha256 = "0a8i0q2f109dljc9pcxvg2csaz2h04m0mdidjcwdzg6x6ly6skbg";
> +  };
> +
> +  vendorSha256 = "03dg7xz9vd81wx0h0igsnl3n6x5lvxkjg4ynjrxxcz3dy65w7da2";
> +
> +  doCheck = false;

A comment as to why tests are disabled would be nice.
