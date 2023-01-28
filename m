From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-watch: fix darwin build
Date: Sat, 28 Jan 2023 16:04:48 +0000
Message-ID: <213072.rc1089760840@nixpkgs.nixlore.dev>
In-Reply-To: <213072.patch.591cb8756025@nixpkgs.nixlore.dev>
References: <213072@nixpkgs.nixlore.dev> <213072.patch.591cb8756025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213072#discussion_r1089760840
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-watch/default.nix b/pkgs/development/tools/rust/cargo-watch/default.nix
> @@ -1,19 +1,19 @@
> [...]
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "cargo-watch";
>    version = "8.3.0";
>  
>    src = fetchFromGitHub {
> -    owner = "passcod";
> +    owner = "watchexec";

please update the homepage as well
