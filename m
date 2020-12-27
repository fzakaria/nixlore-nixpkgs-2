From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podcast: init at 0.17.5
Date: Sun, 27 Dec 2020 22:35:21 +0000
Message-ID: <103203.rc549172099@nixpkgs.nixlore.dev>
In-Reply-To: <103203.patch.f9088f82e653@nixpkgs.nixlore.dev>
References: <103203@nixpkgs.nixlore.dev> <103203.patch.f9088f82e653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103203#discussion_r549172099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/podcast/default.nix b/pkgs/tools/networking/podcast/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +        "https://github.com/njaremko/podcast/commit/ecf96f79c765e36ca86f24dbdcc4a217914479eb.diff";
> +      sha256 = "02pk8r30i1p66lwhnb3a112b612pri8ydd6fpccx71gs4rrl8pkp";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ openssl ] ++ stdenv.lib.optionals stdenv.isDarwin
> +    (with darwin.apple_sdk.frameworks; [ Security ]);

```suggestion
    [ Security ];
```
