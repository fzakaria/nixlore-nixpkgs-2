From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] libreswan: add patch for CVE-2023-23009
Date: Mon, 06 Mar 2023 22:14:22 +0000
Message-ID: <219550.rc1127092287@nixpkgs.nixlore.dev>
In-Reply-To: <219550.rc1125540459@nixpkgs.nixlore.dev>
References: <219550@nixpkgs.nixlore.dev> <219550.rc1125540459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219550#discussion_r1127092287
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/libreswan/default.nix b/pkgs/tools/networking/libreswan/default.nix
> @@ -52,6 +53,13 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-9kLctjXpCVZMqP2Z6kSrQ/YHI7TXbBWO2BKXjEWzmLk=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://libreswan.org/security/CVE-2023-23009/CVE-2023-23009-libreswan-4.4-4.9.patch";

It does, `CVE-2023-23009-libreswan-4.4-4.9.patch` is fine.

https://github.com/flyingcircusio/vulnix/blob/f56f3ac857626171b95e51d98cb6874278f789d3/src/vulnix/derivation.py#L122-L127
