From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnote: init at 0.3.4
Date: Wed, 16 Feb 2022 13:42:51 +0000
Message-ID: <156699.rc807983835@nixpkgs.nixlore.dev>
In-Reply-To: <156699.rc807856777@nixpkgs.nixlore.dev>
References: <156699@nixpkgs.nixlore.dev> <156699.rc807856777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156699#discussion_r807983835
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rnote/default.nix b/pkgs/applications/graphics/rnote/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;
> +    name = "${pname}-${version}";
> +    hash = "sha256-vnLesWXdqNzlWNQsUVy03kfmcDNazQ1BbizQDoG1kgM=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cargo

I get `error: attribute 'cargo' missing` here. Other examples in nixpkgs seem to either use `cargo`, `rust.cargo` or `rustPlatform.rust.cargo`. Is there some sort of a default?
