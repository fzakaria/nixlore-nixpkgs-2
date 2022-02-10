From: "jfchevrette" <jfchevrette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jless: init at 0.7.1
Date: Thu, 10 Feb 2022 00:42:02 +0000
Message-ID: <158834.rc803208424@nixpkgs.nixlore.dev>
In-Reply-To: <158834.rc803204259@nixpkgs.nixlore.dev>
References: <158834@nixpkgs.nixlore.dev> <158834.rc803204259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158834#discussion_r803208424
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jless/default.nix b/pkgs/development/tools/jless/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "jless";
> +    rev = "v${version}";
> +    sha256 = "sha256-gBqyo/N/qF6HCTUrSKNVLiL1fc/JTfip1kNpNCBzRT8=";
> +  };
> +
> +  cargoSha256 = "sha256-PbX61RVbrI2kTuyXK+LhQdJDvNo3KjIQH5eBbL6iUBM=";
> +
> +  doCheck = false;

Good catch. This was actually based off of another similar derivation and I forgot to remove `doCheck = false`. The tests actually all pass so I removed the line. Thanks!
