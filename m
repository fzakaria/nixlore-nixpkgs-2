From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-binutils: init at 0.3.3
Date: Mon, 18 Jan 2021 19:10:54 +0000
Message-ID: <108410.rc559755647@nixpkgs.nixlore.dev>
In-Reply-To: <108410.patch.a299826a27d7@nixpkgs.nixlore.dev>
References: <108410@nixpkgs.nixlore.dev> <108410.patch.a299826a27d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108410#discussion_r559755647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-binutils/default.nix b/pkgs/development/tools/rust/cargo-binutils/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    cp ${./Cargo.lock} $out/Cargo.lock
> +  '';
> +
> +  cargoSha256 = "sha256-Zrl269PacPi81TrGTIDzmVndgGY5i5lYyspiOj43rpw=";
> +
> +  meta = with lib; {
> +    description =
> +      "Cargo subcommands to invoke the LLVM tools shipped with the Rust toolchain ";

```suggestion
    description = "Cargo subcommands to invoke the LLVM tools shipped with the Rust toolchain ";
```
