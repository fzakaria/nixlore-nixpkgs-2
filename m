From: "bsima" <bsima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmni{,srv}: init at 2021-03-26
Date: Wed, 31 Mar 2021 23:11:35 +0000
Message-ID: <118056.rc605277371@nixpkgs.nixlore.dev>
In-Reply-To: <118056.patch.b79f866f8831@nixpkgs.nixlore.dev>
References: <118056@nixpkgs.nixlore.dev> <118056.patch.b79f866f8831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118056#discussion_r605277371
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/gmnisrv/default.nix b/pkgs/servers/gemini/gmnisrv/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, fetchFromSourcehut, pkg-config, openssl, mime-types, scdoc }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gmnvisrv";

ah I typo'd, there's an extra `v`

```diff
-gmnvisrv
+gmnisrv
```
