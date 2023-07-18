From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 01:09:13 +0000
Message-ID: <235024.rc1266059623@nixpkgs.nixlore.dev>
In-Reply-To: <235024.r1533921942@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.r1533921942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266059623
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tclap-1.4/default.nix b/pkgs/development/libraries/tclap-1.4/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, fetchgit
> +, cmake
> +, doxygen
> +, python3
> +}:
> +stdenv.mkDerivation {
> +  pname = "tclap";
> +  version = "1.4-3feeb7b";

```suggestion
  version = "1.4.0-rc1";
```
