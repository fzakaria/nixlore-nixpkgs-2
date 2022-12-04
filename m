From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightningcss: 1.17.0 -> 1.17.1
Date: Sun, 04 Dec 2022 13:17:26 +0000
Message-ID: <204416.rc1038969078@nixpkgs.nixlore.dev>
In-Reply-To: <204416.patch.ae5a00be39af@nixpkgs.nixlore.dev>
References: <204416@nixpkgs.nixlore.dev> <204416.patch.ae5a00be39af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204416#discussion_r1038969078
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lightningcss/default.nix b/pkgs/development/tools/lightningcss/default.nix
> @@ -1,31 +1,39 @@
> [...]
> +  cargoTestFlags = [
> +    "--lib"
> +  ];
>  
>    meta = with lib; {
>      description = "Extremely fast CSS parser, transformer, and minifier written in Rust";
>      homepage = "https://lightningcss.dev/";
> +    chagnelog = "https://github.com/parcel-bundler/lightningcss/releases/tag/v${version}";

Typo: `chagnelog`
