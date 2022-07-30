From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-rust: init at 3.1.0
Date: Sat, 30 Jul 2022 16:01:18 +0000
Message-ID: <183943.rc933852445@nixpkgs.nixlore.dev>
In-Reply-To: <183943.rc933850458@nixpkgs.nixlore.dev>
References: <183943@nixpkgs.nixlore.dev> <183943.rc933850458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183943#discussion_r933852445
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-rust/default.nix b/pkgs/development/tools/protoc-gen-rust/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "3.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "stepancheg";
> +    repo = "rust-protobuf";
> +    sha256 = "sha256-oMcemWuhj9ZRAt93qEkgVghpNaC7TvRDHA9ExthS7Is=";
> +    rev = "v${version}";
> +  };

Done! Agreed that this is a better approach.
