From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] focus-stack: init at 1.4
Date: Fri, 17 Mar 2023 03:01:16 +0000
Message-ID: <221405.rc1139622820@nixpkgs.nixlore.dev>
In-Reply-To: <221405.patch.a53ae00ec5c6@nixpkgs.nixlore.dev>
References: <221405@nixpkgs.nixlore.dev> <221405.patch.a53ae00ec5c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221405#discussion_r1139622820
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/focus-stack/default.nix b/pkgs/applications/graphics/focus-stack/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = version;
> +    hash = "sha256-SoECgBMjWI+n7H6p3hf8J5E9UCLHGiiz5WAsEEioJsU=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config which ronn ];
> +  buildInputs = [ opencv ];
> +
> +  makeFlags = [ "DESTDIR=$(out)" "prefix=" ];

See https://github.com/NixOS/nixpkgs/issues/65718 for the correct usage of DESTDIR and prefix.
