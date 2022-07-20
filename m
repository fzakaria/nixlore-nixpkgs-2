From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-glib: init at 8.0.0
Date: Wed, 20 Jul 2022 02:43:06 +0000
Message-ID: <182148.rc925112039@nixpkgs.nixlore.dev>
In-Reply-To: <182148@nixpkgs.nixlore.dev>
References: <182148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182148#discussion_r925112039
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp-glib/default.nix b/pkgs/development/libraries/arrow-cpp-glib/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, lib
> +, meson
> +, ninja
> +, pkg-config
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "${arrow-cpp.pname}-glib";

```suggestion
  pname = "arrow-glib";
```
