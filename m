From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbera: revert fmt to supported version
Date: Wed, 09 Dec 2020 00:52:12 +0000
Message-ID: <106387.rc538920624@nixpkgs.nixlore.dev>
In-Reply-To: <106387.patch.7cfe87b8319b@nixpkgs.nixlore.dev>
References: <106387@nixpkgs.nixlore.dev> <106387.patch.7cfe87b8319b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106387#discussion_r538920624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gerbera/default.nix b/pkgs/servers/gerbera/default.nix
> @@ -1,7 +1,7 @@
>  { stdenv, fetchFromGitHub
>  , cmake, pkg-config
>  # required
> -, libupnp, libuuid, pugixml, libiconv, sqlite, zlib, spdlog, fmt
> +, libupnp, libuuid, pugixml, libiconv, sqlite, zlib, spdlog, fmt_7_0_1

```suggestion
, libupnp, libuuid, pugixml, libiconv, sqlite, zlib, spdlog, fmt_7_0
```
