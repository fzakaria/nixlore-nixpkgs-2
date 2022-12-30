From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostie: init at 0.2.1
Date: Fri, 30 Dec 2022 23:15:03 +0000
Message-ID: <208375.rc1059544704@nixpkgs.nixlore.dev>
In-Reply-To: <208375.patch.c653df755957@nixpkgs.nixlore.dev>
References: <208375@nixpkgs.nixlore.dev> <208375.patch.c653df755957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208375#discussion_r1059544704
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ghostie/default.nix b/pkgs/tools/misc/ghostie/default.nix
> @@ -0,0 +1,42 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, stdenv
> +, pkg-config
> +, openssl
> +, sqlite

```suggestion
, pkg-config
, openssl
, sqlite
, stdenv
, darwin
```
