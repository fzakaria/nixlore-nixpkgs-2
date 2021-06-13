From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Sun, 13 Jun 2021 22:19:19 +0000
Message-ID: <108063.rc650584912@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r650584912
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mmdoc/default.nix b/pkgs/tools/text/mmdoc/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +xxd,
> +fastJson,
> +libzip,
> +self,
> +ninja,
> +meson,
> +pkg-config
> +} :

```suggestion
{ lib
, stdenv
, fetchFromGitHub

, cmark-gfm
, fastJson
, libzip
, ninja
, meson
, pkg-config
, xxd
}:
```
