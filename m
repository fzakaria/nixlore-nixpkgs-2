From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uftpd: init at 2.15
Date: Fri, 01 Sep 2023 21:41:00 +0000
Message-ID: <252836.rc1313555512@nixpkgs.nixlore.dev>
In-Reply-To: <252836.patch.414b28823caf@nixpkgs.nixlore.dev>
References: <252836@nixpkgs.nixlore.dev> <252836.patch.414b28823caf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252836#discussion_r1313555512
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuev/default.nix b/pkgs/development/libraries/libuev/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libuev";
> +  version = "2.4.0";
> +  src = fetchFromGitHub ({
> +    owner = "troglobit";
> +    repo = pname;

```suggestion
    repo = "libuev";
```
