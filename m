From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handlr-regex: init at 0.8.5
Date: Sun, 14 May 2023 22:27:16 +0000
Message-ID: <229400.rc1193218877@nixpkgs.nixlore.dev>
In-Reply-To: <229400.rc1193209704@nixpkgs.nixlore.dev>
References: <229400@nixpkgs.nixlore.dev> <229400.rc1193209704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229400#discussion_r1193218877
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/handlr-regex/default.nix b/pkgs/tools/misc/handlr-regex/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-X0j62Ntu/ouBVm09iKxU3pps8mbL5V5gA65Maa4b0AY=";
> +  };
> +
> +  cargoSha256 = "sha256-byR7CM876z5tAXmbcUfI0CnJrc/D6CxfjBJhuJMSFmg=";
> +
> +  nativeBuildInputs = [ installShellFiles shared-mime-info ];
> +  buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];

Just in case it's ever relevant, that part was copied verbatim from the module for the original handlr. So the same redundant check is currently present over there.
