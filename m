From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ravedude: init at 0.1.5
Date: Sun, 23 Apr 2023 21:14:37 +0000
Message-ID: <227627.rc1174653538@nixpkgs.nixlore.dev>
In-Reply-To: <227627.patch.0b1acf215bcf@nixpkgs.nixlore.dev>
References: <227627@nixpkgs.nixlore.dev> <227627.patch.0b1acf215bcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227627#discussion_r1174653538
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/ravedude/default.nix b/pkgs/development/tools/rust/ravedude/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "0.1.5";
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "wcY9fvfIn1pWMAh5FI/QFl18CV2xjmRGSwwoRfGvujo=";
> +  };
> +
> +  cargoSha256 = "AOIrB0FRagbA2+JEURF41d+th0AbR++U5WKCcZmh4Os=";

```suggestion
  cargoHash = "AOIrB0FRagbA2+JEURF41d+th0AbR++U5WKCcZmh4Os=";
```
