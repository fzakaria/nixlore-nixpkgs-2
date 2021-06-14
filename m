From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kyotocabinet: 1.2.76 -> 1.2.79
Date: Mon, 14 Jun 2021 15:01:21 +0000
Message-ID: <126836.rc651029559@nixpkgs.nixlore.dev>
In-Reply-To: <126836.patch.c72d26aa526f@nixpkgs.nixlore.dev>
References: <126836@nixpkgs.nixlore.dev> <126836.patch.c72d26aa526f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126836#discussion_r651029559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kyotocabinet/default.nix b/pkgs/development/libraries/kyotocabinet/default.nix
> @@ -1,11 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "kyotocabinet-1.2.76";
> +  name = "kyotocabinet-1.2.79";
>  
>    src = fetchurl {
> -    url = "http://fallabs.com/kyotocabinet/pkg/${name}.tar.gz";
> -    sha256 = "0g6js20x7vnpq4p8ghbw3mh9wpqksya9vwhzdx6dnlf354zjsal1";
> +    url = "https://dbmx.net/kyotocabinet/pkg/${name}.tar.gz";

```suggestion
    url = "https://dbmx.net/kyotocabinet/pkg/kyotocabinet-${version}.tar.gz";
```
