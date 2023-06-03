From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: init at 11.1.0-973.0.1
Date: Sat, 03 Jun 2023 13:01:13 +0000
Message-ID: <234859.rc1215506571@nixpkgs.nixlore.dev>
In-Reply-To: <234859.rc1215492340@nixpkgs.nixlore.dev>
References: <234859@nixpkgs.nixlore.dev> <234859.rc1215492340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234859#discussion_r1215506571
X-GitHub-Login: reckenrode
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

I fixed the typo and repushed.
