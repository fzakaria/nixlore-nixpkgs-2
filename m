From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xssstate: init at 20220924
Date: Fri, 21 Jul 2023 19:40:20 +0000
Message-ID: <244592.rc1271021239@nixpkgs.nixlore.dev>
In-Reply-To: <244592.patch.d7874625cba5@nixpkgs.nixlore.dev>
References: <244592@nixpkgs.nixlore.dev> <244592.patch.d7874625cba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244592#discussion_r1271021239
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xssstate/default.nix b/pkgs/tools/X11/xssstate/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, stdenv
> +, fetchgit
> +, libX11
> +, libXScrnSaver
> +}:
> +stdenv.mkDerivation rec {
> +  name = "xssstate";

```suggestion
  pname = "xssstate";
```
