From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simple-http-server: 0.6.3 -> 0.6.5
Date: Sat, 03 Dec 2022 19:32:32 +0000
Message-ID: <204335.rc1038863147@nixpkgs.nixlore.dev>
In-Reply-To: <204335.patch.e04e72b55223@nixpkgs.nixlore.dev>
References: <204335@nixpkgs.nixlore.dev> <204335.patch.e04e72b55223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204335#discussion_r1038863147
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/simple-http-server/default.nix b/pkgs/servers/simple-http-server/default.nix
> @@ -23,6 +23,7 @@ rustPlatform.buildRustPackage rec {
>    meta = with lib; {
>      description = "Simple HTTP server in Rust";
>      homepage = "https://github.com/TheWaWaR/simple-http-server";
> +    changelog = "https://github.com/TheWaWaR/simple-http-server/tree/v${version}";

```suggestion
    changelog = "https://github.com/TheWaWaR/simple-http-server/releases/tag/v${version}";
```
