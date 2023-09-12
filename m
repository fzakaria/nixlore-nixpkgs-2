From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-rdme: init at 1.4.2
Date: Tue, 12 Sep 2023 09:19:18 +0000
Message-ID: <254590.rc1322736097@nixpkgs.nixlore.dev>
In-Reply-To: <254590.patch.7ccc63eaa280@nixpkgs.nixlore.dev>
References: <254590@nixpkgs.nixlore.dev> <254590.patch.7ccc63eaa280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254590#discussion_r1322736097
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17319,6 +17319,7 @@ with pkgs;
>    cargo-raze = callPackage ../development/tools/rust/cargo-raze {
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
> +  cargo-rdme = callPackage ../development/tools/rust/cargo-rdme { };

```suggestion
  cargo-rdme = callPackage ../development/tools/rust/cargo-rdme {
    inherit (darwin.apple_sdk.frameworks) Security;
  };
```
