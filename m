From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tinyproxy: 1.10.0 -> 1.11.0
Date: Tue, 18 May 2021 01:13:08 +0000
Message-ID: <122757.rc633963061@nixpkgs.nixlore.dev>
In-Reply-To: <122757.patch.ba20ae8053ca@nixpkgs.nixlore.dev>
References: <122757@nixpkgs.nixlore.dev> <122757.patch.ba20ae8053ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122757#discussion_r633963061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tinyproxy/default.nix b/pkgs/tools/networking/tinyproxy/default.nix
> @@ -1,55 +1,26 @@
> [...]
> -    "--enable-transparent" # Allow Tinyproxy to be used as a transparent proxy daemon.
> -    "--enable-reverse"     # Enable reverse proxying.
> -  ] ++
> -  # See: https://github.com/tinyproxy/tinyproxy/issues/1
> -  lib.optional stdenv.isDarwin "--disable-regexcheck";
> -
> -  meta = with lib; {
> +  meta = {

```suggestion
  meta = with lib; {
```
