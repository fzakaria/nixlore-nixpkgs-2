From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-fund: init at 0.2.0
Date: Mon, 17 Aug 2020 05:35:48 +0000
Message-ID: <95628.rc471240803@nixpkgs.nixlore.dev>
In-Reply-To: <95628.patch.ea157645bee8@nixpkgs.nixlore.dev>
References: <95628@nixpkgs.nixlore.dev> <95628.patch.ea157645bee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95628#discussion_r471240803
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-fund/default.nix b/pkgs/development/tools/rust/cargo-fund/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  doCheck = false;
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +
> +  buildInputs = [ openssl ] ++ stdenv.lib.optionals stdenv.isDarwin [ Security libiconv curl ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Discover funding links for your project's dependencies.";

```suggestion
    description = "Discover funding links for your project's dependencies";
```

`meta.description` should not have a period at the end.
