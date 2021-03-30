From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmni{,srv}: init at 2021-03-26
Date: Tue, 30 Mar 2021 12:31:06 +0000
Message-ID: <118056.rc604051610@nixpkgs.nixlore.dev>
In-Reply-To: <118056.patch.4b8f14d9cb35@nixpkgs.nixlore.dev>
References: <118056@nixpkgs.nixlore.dev> <118056.patch.4b8f14d9cb35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118056#discussion_r604051610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/gmni/default.nix b/pkgs/applications/networking/browsers/gmni/default.nix
> @@ -0,0 +1,21 @@
> +{stdenv, lib, fetchFromSourcehut, pkg-config, bearssl, scdoc}:
> +
> +stdenv.mkDerivation rec {
> +  name = "gmni";
> +  version = "2021-03-26";
> +  src = fetchFromSourcehut {

```suggestion
  version = "unstable-2021-03-26";

  src = fetchFromSourcehut {
```
