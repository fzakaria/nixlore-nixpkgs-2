From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-run-bin: init at 1.1.5
Date: Fri, 25 Aug 2023 17:22:01 +0000
Message-ID: <251407.rc1305941363@nixpkgs.nixlore.dev>
In-Reply-To: <251407.patch.fcb7d7e878c6@nixpkgs.nixlore.dev>
References: <251407@nixpkgs.nixlore.dev> <251407.patch.fcb7d7e878c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251407#discussion_r1305941363
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-run-bin/default.nix b/pkgs/development/tools/rust/cargo-run-bin/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  cargoSha256 = "sha256-mNJZjEkuUwo/aqyotqjNj+P50dFFGaJnLQ2CyCYg/1Y=";
> +
> +  # multiple impurities in tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Build, cache, and run binaries scoped in Cargo.toml rather than installing globally. This acts similarly to npm run and gomodrun, and allows your teams to always be running the same tooling versions.";

```suggestion
    description = "Build, cache, and run binaries scoped in Cargo.toml rather than installing globally. This acts similarly to npm run and gomodrun, and allows your teams to always be running the same tooling versions";
```
