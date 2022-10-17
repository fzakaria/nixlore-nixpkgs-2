From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-show-asm: init at 0.1.24
Date: Mon, 17 Oct 2022 14:06:52 +0000
Message-ID: <196390.rc997109594@nixpkgs.nixlore.dev>
In-Reply-To: <196390.patch.22659c50cf1c@nixpkgs.nixlore.dev>
References: <196390@nixpkgs.nixlore.dev> <196390.patch.22659c50cf1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196390#discussion_r997109594
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-show-asm/default.nix b/pkgs/development/tools/rust/cargo-show-asm/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-S7OpHNjiTfQg7aPmHEx6Q/OV5QA9pB29F3MTIeiLAXg=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  postInstall = ''

please use `installShellCompletion` from `installShellFiles`
