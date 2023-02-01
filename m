From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttfb: init at 1.6.0
Date: Wed, 01 Feb 2023 02:40:51 +0000
Message-ID: <212636.rc1092704396@nixpkgs.nixlore.dev>
In-Reply-To: <212636.patch.89bd9fcc57e5@nixpkgs.nixlore.dev>
References: <212636@nixpkgs.nixlore.dev> <212636.patch.89bd9fcc57e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212636#discussion_r1092704396
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ttfb/default.nix b/pkgs/development/tools/ttfb/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildInputs = [
> +    openssl
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +
> +  meta = with lib; {
> +    description = "CLI-Tool to measure the TTFB (time to first byte) of HTTP(S) requests.";

```suggestion
    description = "CLI-Tool to measure the TTFB (time to first byte) of HTTP(S) requests";
```
