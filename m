From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 01:13:27 +0000
Message-ID: <235024.rc1266061856@nixpkgs.nixlore.dev>
In-Reply-To: <235024.r1533921942@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.r1533921942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266061856
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tclap-1.4/default.nix b/pkgs/development/libraries/tclap-1.4/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +}:
> +stdenv.mkDerivation {
> +  pname = "tclap";
> +  version = "1.4-3feeb7b";
> +
> +  src = fetchgit {
> +    url = "git://git.code.sf.net/p/tclap/code";
> +    rev = "3feeb7b2499b37d9cb80890cadaf7c905a9a50c6";

```suggestion
    rev = "refs/tags/${version}";
```
