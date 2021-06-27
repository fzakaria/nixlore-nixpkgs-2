From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exfatprogs: init at 1.1.2
Date: Sun, 27 Jun 2021 16:05:37 +0000
Message-ID: <128314.rc659342876@nixpkgs.nixlore.dev>
In-Reply-To: <128314.patch.a2292607a632@nixpkgs.nixlore.dev>
References: <128314@nixpkgs.nixlore.dev> <128314.patch.a2292607a632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128314#discussion_r659342876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/exfatprogs/default.nix b/pkgs/tools/filesystems/exfatprogs/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchFromGitHub, pkg-config
> +, autoconf, automake, libtool, file
> +}:
> +stdenv.mkDerivation rec {

```suggestion
}:

stdenv.mkDerivation rec {
```
