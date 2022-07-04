From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcppt: 3.5.0 -> 4.2.1
Date: Mon, 04 Jul 2022 13:43:35 +0000
Message-ID: <179711.rc913019500@nixpkgs.nixlore.dev>
In-Reply-To: <179711.patch.3492b73572c3@nixpkgs.nixlore.dev>
References: <179711@nixpkgs.nixlore.dev> <179711.patch.3492b73572c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179711#discussion_r913019500
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catch2/default.nix b/pkgs/development/libraries/catch2/default.nix
> @@ -20,6 +20,6 @@ stdenv.mkDerivation rec {
>      homepage = "http://catch-lib.net";
>      license = licenses.boost;
>      maintainers = with maintainers; [ edwtjo knedlsepp ];
> -    platforms = with platforms; unix;
> +    platforms = [ platforms.unix "x86_64-windows" ];

```suggestion
    platforms = platforms.unix ++ [ "x86_64-windows" ];
```
