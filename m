From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri: init at 1.0.5
Date: Fri, 19 Aug 2022 12:09:39 +0000
Message-ID: <186252.rc950123580@nixpkgs.nixlore.dev>
In-Reply-To: <186252.patch.25cbeb410b62@nixpkgs.nixlore.dev>
References: <186252@nixpkgs.nixlore.dev> <186252.patch.25cbeb410b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186252#discussion_r950123580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-tauri/default.nix b/pkgs/development/tools/rust/cargo-tauri/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, cairo
> +, gtk3
> +, webkitgtk
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "tauri";
> +  version = "1.0.5";
> +  src = fetchFromGitHub {

```suggestion
  version = "1.0.5";

  src = fetchFromGitHub {
```
