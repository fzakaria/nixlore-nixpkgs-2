From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: init at 11.1.0-973.0.1
Date: Sat, 03 Jun 2023 12:38:25 +0000
Message-ID: <234859.rc1215492340@nixpkgs.nixlore.dev>
In-Reply-To: <234859.patch.df7487ff174e@nixpkgs.nixlore.dev>
References: <234859@nixpkgs.nixlore.dev> <234859.patch.df7487ff174e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234859#discussion_r1215492340
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/cctools/llvm.nix b/pkgs/os-specific/darwin/cctools/llvm.nix
> @@ -0,0 +1,101 @@
> [...]
> +in
> +stdenv.mkDerivation {
> +  pname = "cctools-llvm";
> +  version = "${llvmVersion}-${cctoolsVersion}";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  # The `man` output has to be included unconditionally because dariwn.binutils expects it.

```suggestion
  # The `man` output has to be included unconditionally because darwin.binutils expects it.
```
