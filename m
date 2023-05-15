From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperoni: update Cargo.lock and unpin openssl
Date: Mon, 15 May 2023 13:09:25 +0000
Message-ID: <231584.rc1193814510@nixpkgs.nixlore.dev>
In-Reply-To: <231584.rc1193551936@nixpkgs.nixlore.dev>
References: <231584@nixpkgs.nixlore.dev> <231584.rc1193551936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231584#discussion_r1193814510
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/paperoni/default.nix b/pkgs/tools/text/paperoni/default.nix
> @@ -18,17 +19,33 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> -  cargoSha256 = "sha256-iLEIGuVB9ykNcwbXk/donDdBuMvitM54Ax6bszVGaO0=";
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  nativeBuildInputs = [
> +    curl

yes
