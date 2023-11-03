From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringing-lib: init at 0-unstable-2024-05-31
Date: Fri, 03 Nov 2023 12:54:21 +0000
Message-ID: <210560.rc1381643963@nixpkgs.nixlore.dev>
In-Reply-To: <210560.r1712619217@nixpkgs.nixlore.dev>
References: <210560@nixpkgs.nixlore.dev> <210560.r1712619217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210560#discussion_r1381643963
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ringing-lib/default.nix b/pkgs/applications/misc/ringing-lib/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchFromGitHub, lib, autoreconfHook, pkg-config, readline, xercesc }:
> +stdenv.mkDerivation rec {
> +  pname = "ringing-lib";
> +  version = "0.4.0-pre";

```suggestion
  version = "unstable-2022-12-15";
```
