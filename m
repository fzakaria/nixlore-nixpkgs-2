From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dot-http: init at 0.2.0
Date: Sat, 29 Aug 2020 06:35:25 +0000
Message-ID: <96537.rc479615689@nixpkgs.nixlore.dev>
In-Reply-To: <96537.patch.73da67e5c1a2@nixpkgs.nixlore.dev>
References: <96537@nixpkgs.nixlore.dev> <96537.patch.73da67e5c1a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96537#discussion_r479615689
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dot-http/default.nix b/pkgs/development/tools/dot-http/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, rustPlatform, fetchFromGitHub, openssl, pkg-config, lib, libiconv, darwin }:

```suggestion
{ stdenv, rustPlatform, fetchFromGitHub, pkg-config, openssl, libiconv, Security }:
```

`lib` is not needed (see below), it is somewhat of a convention to order native build inputs before build inputs.
