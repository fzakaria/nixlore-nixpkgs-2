From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adds protoc-gen-[prost, prost-crate, prost-serde, tonic]
Date: Thu, 13 Jul 2023 10:11:12 +0000
Message-ID: <203836.rc1262341091@nixpkgs.nixlore.dev>
In-Reply-To: <203836.patch.8104326ce628@nixpkgs.nixlore.dev>
References: <203836@nixpkgs.nixlore.dev> <203836.patch.8104326ce628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203836#discussion_r1262341091
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-prost-crate/default.nix b/pkgs/development/tools/protoc-gen-prost-crate/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  cargoBuildFlags = ["--bin" pname];
> +
> +  nativeBuildInputs = [ protobuf ];
> +
> +  meta = with lib; {
> +    description = "Protocol Buffers compiler plugin powered by Prost!";
> +    homepage = "https://github.com/neoeinstein/protoc-gen-prost";

```suggestion
    homepage = "https://github.com/neoeinstein/protoc-gen-prost";
    changelog = "https://github.com/neoeinstein/protoc-gen-prost/blob/main/CHANGELOG.md";
```

and for the other packages as well.
