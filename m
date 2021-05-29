From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-bitbake: init at 0.3.15
Date: Sat, 29 May 2021 00:10:18 +0000
Message-ID: <124781.rc641861198@nixpkgs.nixlore.dev>
In-Reply-To: <124781.patch.60f59884e944@nixpkgs.nixlore.dev>
References: <124781@nixpkgs.nixlore.dev> <124781.patch.60f59884e944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124781#discussion_r641861198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-bitbake/default.nix b/pkgs/development/tools/rust/cargo-bitbake/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  cargoSha256 = "0mm6059wjh5p8923dwz55dpwi55gq2bcmpx7kn40pq5ppkiqjiw9";
> +
> +  meta = with lib; {
> +    description =
> +      "Cargo extension that can generate BitBake recipes utilizing the classes from meta-rust";

```suggestion
    description = "Cargo extension that can generate BitBake recipes utilizing the classes from meta-rust";
```
