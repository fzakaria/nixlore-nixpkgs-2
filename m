From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-rust: init at 3.1.0
Date: Sun, 31 Jul 2022 03:04:25 +0000
Message-ID: <183943.rc933917839@nixpkgs.nixlore.dev>
In-Reply-To: <183943.patch.ea836299d645@nixpkgs.nixlore.dev>
References: <183943@nixpkgs.nixlore.dev> <183943.patch.ea836299d645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183943#discussion_r933917839
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-rust/default.nix b/pkgs/development/tools/protoc-gen-rust/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-cJUo8qEsVhVHZBuRKDtspFmhmbL4YHFIy2rrx0EkgXg=";
> +
> +  cargoBuildFlags = ["--bin" "protoc-gen-rust"];
> +
> +  nativeBuildInputs = [ protobuf ];
> +  doCheck = true;

This is the default for Rust packages.

```suggestion
```
