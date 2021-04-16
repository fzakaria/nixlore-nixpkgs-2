From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ja2-stracciatella 0.16.1 -> 0.17.0
Date: Fri, 16 Apr 2021 10:47:30 +0000
Message-ID: <119604.rc614744746@nixpkgs.nixlore.dev>
In-Reply-To: <119604.patch.cf8ebdc9c658@nixpkgs.nixlore.dev>
References: <119604@nixpkgs.nixlore.dev> <119604.patch.cf8ebdc9c658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119604#discussion_r614744746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ja2-stracciatella/default.nix b/pkgs/games/ja2-stracciatella/default.nix
> @@ -1,45 +1,66 @@
> [...]
> +    url = gtestUrl;
> +    sha256 = "1jvdf56gcvhyi9fj70gcigxva2sad6dfmnj3grxfql8mk9x1bjcx";
>    };
>  in
>  stdenv.mkDerivation {
>    pname = "ja2-stracciatella";
>    inherit src;
>    inherit version;

```suggestion
  inherit src version;
```
