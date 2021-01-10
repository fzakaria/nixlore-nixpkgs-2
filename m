From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan2: add aarch64-linux to platforms
Date: Sun, 10 Jan 2021 18:54:39 +0000
Message-ID: <108892.rc554607834@nixpkgs.nixlore.dev>
In-Reply-To: <108892.rc554495620@nixpkgs.nixlore.dev>
References: <108892@nixpkgs.nixlore.dev> <108892.rc554495620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108892#discussion_r554607834
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/botan/generic.nix b/pkgs/development/libraries/botan/generic.nix
> @@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
>      inherit version;
>      description = "Cryptographic algorithms library";
>      maintainers = with maintainers; [ raskin ];
> -    platforms = ["x86_64-linux" "i686-linux" "x86_64-darwin"];
> +    platforms = ["aarch64-linux" "x86_64-linux" "i686-linux" "x86_64-darwin"];

`platforms.unix` sounds sensible then :+1:
