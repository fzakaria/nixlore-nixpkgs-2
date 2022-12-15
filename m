From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-chef: init at 0.1.50
Date: Thu, 15 Dec 2022 00:42:05 +0000
Message-ID: <206068.rc1049105776@nixpkgs.nixlore.dev>
In-Reply-To: <206068.patch.56472fc512f7@nixpkgs.nixlore.dev>
References: <206068@nixpkgs.nixlore.dev> <206068.patch.56472fc512f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206068#discussion_r1049105776
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-chef/default.nix b/pkgs/development/tools/rust/cargo-chef/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-5xj4/uxuMhlqY1ncrMU1IFWdVB4ZjHVXg0ZbRXDvIak=";
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Rust cargo dependencies cacher";

```suggestion
    description = "A cargo-subcommand to speed up Rust Docker builds using Docker layer caching";
```
