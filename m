From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlprop: init at 2022-08-18
Date: Tue, 29 Nov 2022 20:42:30 +0000
Message-ID: <202931.rc1035265523@nixpkgs.nixlore.dev>
In-Reply-To: <202931.patch.9454b54ed235@nixpkgs.nixlore.dev>
References: <202931@nixpkgs.nixlore.dev> <202931.patch.9454b54ed235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202931#discussion_r1035265523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wlprop/default.nix b/pkgs/tools/wayland/wlprop/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchgit {
> +    url = "https://gist.github.com/f313386043395ff06570e02af2d9a8e0";
> +    rev = "758c548bfb4be5b437c428c8062b3987f126f002";
> +    sha256 = "sha256-ZJ9LYYrU2cNYikiVNTlEcI4QXcoqfl7iwk3Be+NhGG8=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ gawk jq slurp sway ];

Adding those here would only do something of they are used as shebangs.
