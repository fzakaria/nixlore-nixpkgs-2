From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bump: init at 1.1.1
Date: Tue, 26 Sep 2023 10:38:32 +0000
Message-ID: <257410.rc1337005359@nixpkgs.nixlore.dev>
In-Reply-To: <257410@nixpkgs.nixlore.dev>
References: <257410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257410#discussion_r1337005359
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-bump/default.nix b/pkgs/development/tools/rust/cargo-bump/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  cargoHash = "sha256-mp2y5q0GYfSlB5aPC6MY9Go8a2JAiPKtVYL9SewfloI=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +  ] ++ lib.optionals stdenv.isDarwin [

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [
```
