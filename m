From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trinsic-cli: init at 1.1.0
Date: Thu, 18 Nov 2021 13:51:58 +0000
Message-ID: <146458.rc752260702@nixpkgs.nixlore.dev>
In-Reply-To: <146458.patch.d87cb1d3c8e4@nixpkgs.nixlore.dev>
References: <146458@nixpkgs.nixlore.dev> <146458.patch.d87cb1d3c8e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146458#discussion_r752260702
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/trinsic-cli/default.nix b/pkgs/tools/admin/trinsic-cli/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "trinsic-id";
> +    repo = "sdk";
> +    sha256 = "sha256:04lq2yv8ifh75wl63g03yh7rw6i83vsrn5g6injqjlsa4g4c928d";
> +  };
> +
> +  cargoSha256 = "b932fe848c9400f803cc242c6febd3119f3e2b5e4bdb1ed0ef9100b811e217fb";
> +
> +  preBuild = "cd ./cli";

If we are no longer extracting the source manually then it's cleaner to use `sourceRoot = "cli"`
