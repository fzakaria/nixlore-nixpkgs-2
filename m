From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xschem and gaw
Date: Sat, 12 Mar 2022 16:28:24 +0000
Message-ID: <163849.rc825321990@nixpkgs.nixlore.dev>
In-Reply-To: <163849.patch.5d702c6b2344@nixpkgs.nixlore.dev>
References: <163849@nixpkgs.nixlore.dev> <163849.patch.5d702c6b2344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163849#discussion_r825321990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/gaw/default.nix b/pkgs/applications/science/electronics/gaw/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchurl
> +, lib
> +, gtk3
> +, pkg-config
> +}:
> +
> +stdenv.mkDerivation rec {
> +

```suggestion
```
