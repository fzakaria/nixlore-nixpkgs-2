From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbpctrl: init at unstable-2023-02-07
Date: Tue, 07 Feb 2023 06:59:11 +0000
Message-ID: <215048.rc1098244892@nixpkgs.nixlore.dev>
In-Reply-To: <215048.patch.f1d41d287484@nixpkgs.nixlore.dev>
References: <215048@nixpkgs.nixlore.dev> <215048.patch.f1d41d287484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215048#discussion_r1098244892
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pbpctrl/default.nix b/pkgs/applications/audio/pbpctrl/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "${pname}";
> +    rev = "9fef4bb88046a9f00719b189f8e378c8dbdb8ee6";
> +    hash = "sha256-8YbsBqqITJ9bKzbGX6d/CSBb8wzr6bDzy8vsyntL1CA=";
> +  };
> +
> +  cargoHash = "sha256-sXbae1XfIiyvW2JaoHzI4vImOGBenZcZuVvJlYwdvQ8=";
> +
> +  nativeBuildInputs = [ pkg-config ];

```suggestion
  nativeBuildInputs = [ pkg-config protoc ];
```
