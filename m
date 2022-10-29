From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-lambda: init at 0.11.2
Date: Sat, 29 Oct 2022 09:11:54 +0000
Message-ID: <196701.rc1008666743@nixpkgs.nixlore.dev>
In-Reply-To: <196701.patch.4f9179c1f6d5@nixpkgs.nixlore.dev>
References: <196701@nixpkgs.nixlore.dev> <196701.patch.4f9179c1f6d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196701#discussion_r1008666743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-IK4HVj8Y8Vz+mza8G9C+m5JRfNT3BWWdlbQQkJPu6RI=";
> +  };
> +
> +  cargoSha256 = "sha256-oSqoSvv8IiChtduQQA31wItHcsnRBAQgOCrQN4sjcx8=";
> +
> +  buildInputs = []
> +    ++ lib.optionals stdenv.isDarwin [ Security ];

```suggestion
    buildInputs = lib.optionals stdenv.isDarwin [ Security ];
```
