From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox-syncserver: init
Date: Wed, 08 Jun 2022 05:32:57 +0000
Message-ID: <176835.rc891935471@nixpkgs.nixlore.dev>
In-Reply-To: <176835.patch.fd184d63e929@nixpkgs.nixlore.dev>
References: <176835@nixpkgs.nixlore.dev> <176835.patch.fd184d63e929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176835#discussion_r891935471
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/syncstorage-rs/default.nix b/pkgs/servers/syncstorage-rs/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  # probably not needed after the next release
> +  buildFeatures = [ "grpcio/openssl" ];
> +
> +  # almost all tests need a DB to test against
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Mozilla Sync Storage built with Rust.";

```suggestion
    description = "Mozilla Sync Storage built with Rust";
```
