From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcollectd: init at 0.11.99.0
Date: Tue, 14 Jul 2020 14:30:12 +0000
Message-ID: <93118.rc454399524@nixpkgs.nixlore.dev>
In-Reply-To: <93118.patch.7e90346e1605@nixpkgs.nixlore.dev>
References: <93118@nixpkgs.nixlore.dev> <93118.patch.7e90346e1605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93118#discussion_r454399524
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kcollectd/default.nix b/pkgs/tools/misc/kcollectd/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    owner = "aerusso";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0h4ymvzihzbmyv3z0bp28g94wxc6c7lgi3my0xbka3advxr811gn";
> +  };
> +
> +  strictDeps = true;
> +  nativeBuildInputs = [ cmake shared_mime_info ];

There's no such attribute `shared_mime_info`, that's why the ci error.
