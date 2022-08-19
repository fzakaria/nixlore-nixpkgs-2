From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri: init at 1.0.5
Date: Fri, 19 Aug 2022 12:10:08 +0000
Message-ID: <186252.rc950123906@nixpkgs.nixlore.dev>
In-Reply-To: <186252.patch.25cbeb410b62@nixpkgs.nixlore.dev>
References: <186252@nixpkgs.nixlore.dev> <186252.patch.25cbeb410b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186252#discussion_r950123906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-tauri/default.nix b/pkgs/development/tools/rust/cargo-tauri/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  cargoSha256 = "sha256-iFXuVrxE/QmM+TAZmN8Ivt6Le19NWYIfVn1PNPvmhZo=";
> +
> +  buildInputs = [ glibc libsoup cairo gtk3 webkitgtk ];
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  meta = with lib; {
> +    description = "Build smaller, faster, and more secure desktop applications with a web frontend.";

```suggestion
    description = "Build smaller, faster, and more secure desktop applications with a web frontend";
```
