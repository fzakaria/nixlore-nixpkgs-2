From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nushell: 0.65.0 -> 0.67.0
Date: Sun, 31 Jul 2022 19:10:01 +0000
Message-ID: <183712.rc934027513@nixpkgs.nixlore.dev>
In-Reply-To: <183712.rc933590340@nixpkgs.nixlore.dev>
References: <183712@nixpkgs.nixlore.dev> <183712.rc933590340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183712#discussion_r934027513
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -21,16 +21,16 @@
> [...]
>      rev = version;
> -    sha256 = "sha256-KgXhmAOJaAvmNuDqSaW+h6GF5rWYgj8/wn+vz9V9S7M=";
> +    sha256 = "sha256-PaPj2hbObY4wXubN3Mvr0TlpI13Zgkey90qAgpB0qOo=";
>    };
>  
> -  cargoSha256 = "sha256-YqtM/1p6oP0+E0rYSFPeCbof06E81eC2PZIwkU7J0I4=";
> +  cargoSha256 = "sha256-4gYafGaQu+UWMQoQ9bf8Cm5rKZhO5ZbKDOitC4HXNdI=";
>    # Since 0.34, nu has an indirect dependency on `zstd-sys` (via `polars` and

[This patch](https://gist.github.com/liketechnik/bfa19583cdcd55e6778615dfb17488b7) (unfortunately comment attachments do not support diffs, so linked as a gist) added to `cargoPatches` allows to use the system zstd with nushell 0.66.2. 

It's a (minor) modification of the patch from the original issue linked above. I've changed to location of the zstd dependency, in order to workaround rust-lang/cargo#7880.
