From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: 2021-04-05 -> 2021-04-12
Date: Mon, 12 Apr 2021 13:31:02 +0000
Message-ID: <119211.rc611630516@nixpkgs.nixlore.dev>
In-Reply-To: <119211.patch.62b44d8dfaf6@nixpkgs.nixlore.dev>
References: <119211@nixpkgs.nixlore.dev> <119211.patch.62b44d8dfaf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119211#discussion_r611630516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
> @@ -5,19 +5,19 @@
> [...]
>  let
> -  rev = "2021-04-05";
> +  rev = "2021-04-12";
>  in
>  
>  rustPlatform.buildRustPackage {
>    pname = "rust-analyzer-unwrapped";
>    version = "unstable-${rev}";

```suggestion
  version = "2021-04-12";
```
