From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirakurun: build with yarn2nix
Date: Mon, 06 Sep 2021 13:39:31 +0000
Message-ID: <136794.rc702910118@nixpkgs.nixlore.dev>
In-Reply-To: <136794.patch.342966e0d339@nixpkgs.nixlore.dev>
References: <136794@nixpkgs.nixlore.dev> <136794.patch.342966e0d339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136794#discussion_r702910118
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mirakurun/default.nix b/pkgs/applications/video/mirakurun/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    rev = version;
> +    sha256 = "1fmzi3jc3havvpc1kz5z16k52lnrsmc3b5yqyxc7i911gqyjsxzr";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  mirakurun = mkYarnPackage rec {
> +    inherit pname version src;

it's super weird but mkYarnPackage doesn't take pname, it takes name
