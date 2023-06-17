From: "nyanotech" <nyanotech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncplay: fix client tls support
Date: Sat, 17 Jun 2023 17:38:25 +0000
Message-ID: <238076.rc1233100019@nixpkgs.nixlore.dev>
In-Reply-To: <238076.rc1232993938@nixpkgs.nixlore.dev>
References: <238076@nixpkgs.nixlore.dev> <238076.rc1232993938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238076#discussion_r1233100019
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pem/default.nix b/pkgs/development/python-modules/pem/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    hash = "sha256-mftLdgtgb5J4zwsb1F/4v4K7XTy4VSZBMy3zPV2f1uA=";
> +  };
> +
> +  patches = [  ];
> +
> +  postPatch = '''';
> +
> +  propagatedNativeBuildInputs = [];

whoops. slipped in while I was reshuffling PRs. fixed.
