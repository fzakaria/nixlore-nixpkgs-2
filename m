From: "penguwin" <penguwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] img-cat: init at 1.2.0
Date: Thu, 29 Oct 2020 13:39:15 +0000
Message-ID: <101937.rc514264821@nixpkgs.nixlore.dev>
In-Reply-To: <101937.rc513524744@nixpkgs.nixlore.dev>
References: <101937@nixpkgs.nixlore.dev> <101937.rc513524744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101937#discussion_r514264821
X-GitHub-Login: penguwin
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

Good catch, thanks! I've removed `doCheck`
