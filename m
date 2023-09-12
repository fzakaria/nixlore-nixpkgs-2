From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-rdme: init at 1.4.2
Date: Tue, 12 Sep 2023 09:52:50 +0000
Message-ID: <254590.rc1322777993@nixpkgs.nixlore.dev>
In-Reply-To: <254590.rc1322734862@nixpkgs.nixlore.dev>
References: <254590@nixpkgs.nixlore.dev> <254590.rc1322734862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254590#discussion_r1322777993
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-rdme/default.nix b/pkgs/development/tools/rust/cargo-rdme/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-ZveL/6iWxnEz13iHdTjDA4JT29CbvWjrIvblI65XuMM=";
> +  };
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security

I’m not sure what’s the ratoinale for this change though, could you explain it a bit?
