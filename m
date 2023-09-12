From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-rdme: init at 1.4.2
Date: Tue, 12 Sep 2023 09:16:16 +0000
Message-ID: <254590.rc1322731754@nixpkgs.nixlore.dev>
In-Reply-To: <254590.r1621749861@nixpkgs.nixlore.dev>
References: <254590@nixpkgs.nixlore.dev> <254590.r1621749861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254590#discussion_r1322731754
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-rdme/default.nix b/pkgs/development/tools/rust/cargo-rdme/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo-rdme";
> +  version = "1.4.2";
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-ZveL/6iWxnEz13iHdTjDA4JT29CbvWjrIvblI65XuMM=";

```suggestion
    hash = "sha256-ZveL/6iWxnEz13iHdTjDA4JT29CbvWjrIvblI65XuMM=";
```
