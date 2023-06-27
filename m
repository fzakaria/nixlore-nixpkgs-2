From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Tue, 27 Jun 2023 10:34:17 +0000
Message-ID: <238777.rc1243522930@nixpkgs.nixlore.dev>
In-Reply-To: <238777.r1494948023@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.r1494948023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1243522930
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm-es/default.nix b/pkgs/os-specific/linux/esdm-es/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchFromGitHub, kernel, kmod, esdm }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "esdm-es";
> +  version = "0.6.0";

```suggestion
  version = "${esdm.version}";
```
