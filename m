From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-cyclonedx: init at 0.3.7
Date: Thu, 17 Nov 2022 11:41:27 +0000
Message-ID: <199406.rc1025082363@nixpkgs.nixlore.dev>
In-Reply-To: <199406.patch.2139320a9d22@nixpkgs.nixlore.dev>
References: <199406@nixpkgs.nixlore.dev> <199406.patch.2139320a9d22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199406#discussion_r1025082363
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-cyclonedx/default.nix b/pkgs/development/tools/rust/cargo-cyclonedx/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "0.3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "CycloneDX";
> +    repo = "cyclonedx-rust-cargo";
> +    rev = "${pname}-${version}";
> +    hash = "sha256-xr3YNjQp+XhIWIqJ1rPUyM9mbtWGExlFEj28/SB8vfE=";
> +  };

This source does not exist, it looks like you want the fetchCrate.
