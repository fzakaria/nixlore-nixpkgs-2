From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] songrec: init at 0.1.8
Date: Tue, 01 Jun 2021 18:24:43 +0000
Message-ID: <125243.rc643382676@nixpkgs.nixlore.dev>
In-Reply-To: <125243.patch.059950a2d49c@nixpkgs.nixlore.dev>
References: <125243@nixpkgs.nixlore.dev> <125243.patch.059950a2d49c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125243#discussion_r643382676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/songrec/default.nix b/pkgs/applications/audio/songrec/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "sha256-6siGLegNgvLdP7engwpKmhzWYqBXcMsfaXhJJ1tIqJg=";
> +  };
> +
> +  cargoSha256 = "sha256-H4qJYcFjip71EVTGw50goj0HjKN9fmjQZqQDhaSKlaQ=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ alsaLib gtk3.dev openssl.dev ];

```suggestion
  buildInputs = [ alsaLib gtk3 openssl ];
```

the dev outputs should be choosen automatically.
