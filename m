From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-leptos: init at 0.1.8
Date: Sun, 19 Mar 2023 21:13:16 +0000
Message-ID: <222083.rc1141469539@nixpkgs.nixlore.dev>
In-Reply-To: <222083.patch.f80cb7d1476d@nixpkgs.nixlore.dev>
References: <222083@nixpkgs.nixlore.dev> <222083.patch.f80cb7d1476d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222083#discussion_r1141469539
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15974,6 +15974,8 @@ with pkgs;
>    cargo-edit = callPackage ../development/tools/rust/cargo-edit {
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
> +  cargo-leptos = callPackage ../development/tools/rust/cargo-leptos {
> +    inherit (darwin.apple_sdk.frameworks) Security;

And here.
