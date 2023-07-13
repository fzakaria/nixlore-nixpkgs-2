From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adds protoc-gen-[prost, prost-crate, prost-serde, tonic]
Date: Thu, 13 Jul 2023 10:12:47 +0000
Message-ID: <203836.rc1262342710@nixpkgs.nixlore.dev>
In-Reply-To: <203836.patch.8104326ce628@nixpkgs.nixlore.dev>
References: <203836@nixpkgs.nixlore.dev> <203836.patch.8104326ce628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203836#discussion_r1262342710
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-prost-crate/default.nix b/pkgs/development/tools/protoc-gen-prost-crate/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-MtGeU2PnVYPXb3nly2UaryjmjMz1lxcvYDjFiwf58FA=";
> +  };
> +
> +  cargoSha256 = "sha256-dcKJRX/iHIWEmBD2nTMyQozxld8b7dhxxB85quPUysg=";
> +
> +  cargoBuildFlags = ["--bin" pname];

```suggestion
  cargoBuildFlags = [ "--bin" pname ];
```

Just to keep the style consistent within the file.
