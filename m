From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esbuild: init at v0.11.12
Date: Thu, 22 Apr 2021 00:16:35 +0000
Message-ID: <120121.rc617976804@nixpkgs.nixlore.dev>
In-Reply-To: <120121.rc617971887@nixpkgs.nixlore.dev>
References: <120121@nixpkgs.nixlore.dev> <120121.rc617971887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120121#discussion_r617976804
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/esbuild/default.nix b/pkgs/development/web/esbuild/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    sha256 = "1mxj4mrq1zbvv25alnc3s36bhnnhghivgwp45a7m3cp1389ffcd1";
> +  };
> +
> +  vendorSha256 = "1n5538yik72x94vzfq31qaqrkpxds5xys1wlibw2gn2am0z5c06q";
> +
> +  doCheck = false;

This is just a leftover because I based this on [minify](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/minify/default.nix), tests work fine.
