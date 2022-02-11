From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Fri, 11 Feb 2022 14:58:12 +0000
Message-ID: <158793.rc804728729@nixpkgs.nixlore.dev>
In-Reply-To: <158793.rc804711358@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev> <158793.rc804711358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#discussion_r804728729
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/keyd/default.nix b/pkgs/tools/inputmethods/keyd/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "keyd";
> +    rev = "v${version}";
> +    sha256 = "sha256-Mb5LU8xsX8H/k3yMQiaCw4BVMphxNo25HPE0sMWTD8Y=";
> +  };
> +
> +  makeFlags = [ "DESTDIR=${placeholder "out"}" "PREFIX=" ];
> +
> +  buildInputs = [ python python39Packages.xlib ];

Fixed in latest commit
